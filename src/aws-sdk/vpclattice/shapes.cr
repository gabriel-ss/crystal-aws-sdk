require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::VPCLattice
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The user does not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Summary information about an access log subscription.
  class AccessLogSubscriptionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the access log subscription.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the access log subscription
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the service or service network.
    member resource_id : ::String, "resourceId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the service or service network.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the destination.
    member destination_arn : ::String, "destinationArn", required: true

    # **Required.**
    # The date and time that the access log subscription was created, in
    # ISO-8601 format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time that the access log subscription was last updated,
    # in ISO-8601 format.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Log type of the service network.
    member service_network_log_type : (AWS::VPCLattice::ServiceNetworkLogType | ::String), "serviceNetworkLogType", converter: AWS::VPCLattice::Converters::ServiceNetworkLogType

    define_shape_methods
  end

  # The Amazon Resource Name (ARN) of the resource.
  class ArnResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the resource.
    member arn : ::String, "arn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::AuthPolicyState, AuthPolicyState,
    {Active, "Active", ""},
    {Inactive, "Inactive", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::AuthType, AuthType,
    {None, "NONE", ""},
    {AwsIam, "AWS_IAM", ""},
  )

  class BatchUpdateRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the service.
    member service_identifier : ::String, "serviceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceIdentifier"}

    # **Required.**
    # The ID or ARN of the listener.
    member listener_identifier : ::String, "listenerIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "listenerIdentifier"}

    # **Required.**
    # The rules for the specified listener.
    member rules : ::Array(AWS::VPCLattice::RuleUpdate), "rules", required: true

    define_shape_methods
  end

  class BatchUpdateRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The rules that were successfully updated.
    member successful : ::Array(AWS::VPCLattice::RuleUpdateSuccess), "successful"

    # The rules that the operation couldn't update.
    member unsuccessful : ::Array(AWS::VPCLattice::RuleUpdateFailure), "unsuccessful"

    define_shape_methods
  end

  # Describes a CIDR resource, which represents a network segment as one or
  # more CIDR ranges.
  class CidrResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The CIDR ranges of the network segment, for example, `10.0.0.0/16`.
    member cidr_ranges : ::Array(::String), "cidrRanges"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The resource ID.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The resource type.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource. Updating
  # or deleting a resource can cause an inconsistent state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateAccessLogSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the service network or service.
    member resource_identifier : ::String, "resourceIdentifier", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the destination. The supported
    # destination types are CloudWatch Log groups, Kinesis Data Firehose
    # delivery streams, and Amazon S3 buckets.
    member destination_arn : ::String, "destinationArn", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry a request that completed
    # successfully using the same client token and parameters, the retry
    # succeeds without performing any actions. If the parameters aren't
    # identical, the retry fails.
    member client_token : ::String, "clientToken"

    # The type of log that monitors your Amazon VPC Lattice service
    # networks.
    member service_network_log_type : (AWS::VPCLattice::ServiceNetworkLogType | ::String), "serviceNetworkLogType", converter: AWS::VPCLattice::Converters::ServiceNetworkLogType

    # The tags for the access log subscription.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAccessLogSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the access log subscription.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the access log subscription.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the service network or service.
    member resource_id : ::String, "resourceId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the service network or service.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the log destination.
    member destination_arn : ::String, "destinationArn", required: true

    # The type of log that monitors your Amazon VPC Lattice service
    # networks.
    member service_network_log_type : (AWS::VPCLattice::ServiceNetworkLogType | ::String), "serviceNetworkLogType", converter: AWS::VPCLattice::Converters::ServiceNetworkLogType

    define_shape_methods
  end

  class CreateListenerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the service.
    member service_identifier : ::String, "serviceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceIdentifier"}

    # **Required.**
    # The name of the listener. A listener name must be unique within a
    # service. The valid characters are a-z, 0-9, and hyphens (-). You can't
    # use a hyphen as the first or last character, or immediately after
    # another hyphen.
    member name : ::String, "name", required: true

    # **Required.**
    # The listener protocol.
    member protocol : (AWS::VPCLattice::ListenerProtocol | ::String), "protocol", converter: AWS::VPCLattice::Converters::ListenerProtocol, required: true

    # **Required.**
    # The action for the default rule. Each listener has a default rule. The
    # default rule is used if no other rules match.
    member default_action : AWS::VPCLattice::RuleAction::Type, "defaultAction", converter: AWS::VPCLattice::RuleAction, required: true

    # The listener port. You can specify a value from 1 to 65535. For HTTP,
    # the default is 80. For HTTPS, the default is 443.
    member port : ::Int32, "port"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry a request that completed
    # successfully using the same client token and parameters, the retry
    # succeeds without performing any actions. If the parameters aren't
    # identical, the retry fails.
    member client_token : ::String, "clientToken"

    # The tags for the listener.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateListenerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the listener.
    member arn : ::String, "arn"

    # The ID of the listener.
    member id : ::String, "id"

    # The name of the listener.
    member name : ::String, "name"

    # The protocol of the listener.
    member protocol : (AWS::VPCLattice::ListenerProtocol | ::String), "protocol", converter: AWS::VPCLattice::Converters::ListenerProtocol

    # The port number of the listener.
    member port : ::Int32, "port"

    # The Amazon Resource Name (ARN) of the service.
    member service_arn : ::String, "serviceArn"

    # The ID of the service.
    member service_id : ::String, "serviceId"

    # The action for the default rule.
    member default_action : AWS::VPCLattice::RuleAction::Type, "defaultAction", converter: AWS::VPCLattice::RuleAction

    define_shape_methods
  end

  class CreateResourceConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the resource configuration. The name must be unique within
    # the account. The valid characters are a-z, 0-9, and hyphens (-). You
    # can't use a hyphen as the first or last character, or immediately
    # after another hyphen.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of resource configuration. A resource configuration can be
    # one of the following types:
    #
    # - **SINGLE** - A single resource.
    # - **GROUP** - A group of resources. You must create a group resource
    #   configuration before you create a child resource configuration.
    # - **CHILD** - A single resource that is part of a group resource
    #   configuration.
    # - **ARN** - An Amazon Web Services resource.
    # - **CIDR** - A network segment, expressed as a range of IP addresses
    #   (a CIDR block). Use this type to share a portion of your network
    #   rather than an individual resource. A consumer accesses the
    #   resources within the CIDR range through a `Tunnel` VPC endpoint. You
    #   can't add a CIDR resource configuration to a service network. A CIDR
    #   resource configuration must be associated with a resource gateway
    #   whose DNS resolution is set to `IN_VPC`.
    member type_ : (AWS::VPCLattice::ResourceConfigurationType | ::String), "type", converter: AWS::VPCLattice::Converters::ResourceConfigurationType, required: true

    # (SINGLE, GROUP, CHILD, CIDR) The port ranges that a consumer can use
    # to access a resource configuration (for example: 1-65535). You can
    # separate port ranges using commas (for example: 1,2,22-30). To resolve
    # DNS through a CIDR resource configuration, include port 53 in the port
    # ranges.
    member port_ranges : ::Array(::String), "portRanges"

    # (SINGLE, GROUP, CIDR) The protocol accepted by the resource
    # configuration. The default is `TCP`. `TCP_UDP` is supported only for
    # CIDR resource configurations; specify it for a CIDR resource
    # configuration to allow DNS resolution, which uses UDP.
    member protocol : (AWS::VPCLattice::ProtocolType | ::String), "protocol", converter: AWS::VPCLattice::Converters::ProtocolType

    # (SINGLE, GROUP, ARN, CIDR) The ID or ARN of the resource gateway used
    # to connect to the resource configuration. For a child resource
    # configuration, this value is inherited from the parent resource
    # configuration. For a CIDR resource configuration, the associated
    # resource gateway must have its DNS resolution set to `IN_VPC` so that
    # DNS queries resolve in the context of your VPC.
    member resource_gateway_identifier : ::String, "resourceGatewayIdentifier"

    # (CHILD) The ID or ARN of the parent resource configuration of type
    # `GROUP`. This is used to associate a child resource configuration with
    # a group resource configuration.
    member resource_configuration_group_identifier : ::String, "resourceConfigurationGroupIdentifier"

    # Identifies the resource configuration in one of the following ways:
    #
    # - **Amazon Resource Name (ARN)** - Supported resource-types that are
    #   provisioned by Amazon Web Services services, such as RDS databases,
    #   can be identified by their ARN.
    # - **Domain name** - Any domain name that is publicly resolvable.
    # - **IP address** - For IPv4 and IPv6, only IP addresses in the VPC are
    #   supported.
    # - **CIDR range** - For a resource configuration of type CIDR, specify
    #   a `cidrResource` with one or more `cidrRanges` (for example,
    #   `10.0.0.0/16`) that cover the IP addresses of the resources you want
    #   to make accessible. You can specify up to 10 ranges, using IPv4,
    #   IPv6, or both, and each range must include a prefix length. To
    #   represent your entire network, specify `0.0.0.0/0` (IPv4) or `::/0`
    #   (IPv6) as the only range. You can't use reserved ranges such as
    #   `169.254.0.0/16`, `100.64.0.0/10`, `224.0.0.0/4`, `fe80::/10`, or
    #   `ff00::/8`.
    member resource_configuration_definition : AWS::VPCLattice::ResourceConfigurationDefinition::Type, "resourceConfigurationDefinition", converter: AWS::VPCLattice::ResourceConfigurationDefinition

    # (SINGLE, GROUP, ARN) Specifies whether the resource configuration can
    # be associated with a sharable service network. The default is false.
    member allow_association_to_shareable_service_network : ::Bool, "allowAssociationToShareableServiceNetwork"

    # A custom domain name for your resource configuration. Additionally,
    # provide a DomainVerificationID to prove your ownership of a domain.
    member custom_domain_name : ::String, "customDomainName"

    # (GROUP) The group domain for a group resource configuration. Any
    # domains that you create for the child resource are subdomains of the
    # group domain. Child resources inherit the verification status of the
    # domain.
    member group_domain : ::String, "groupDomain"

    # The domain verification ID of your verified custom domain name. If you
    # don't provide an ID, you must configure the DNS settings yourself.
    member domain_verification_identifier : ::String, "domainVerificationIdentifier"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry a request that completed
    # successfully using the same client token and parameters, the retry
    # succeeds without performing any actions. If the parameters aren't
    # identical, the retry fails.
    member client_token : ::String, "clientToken"

    # The tags for the resource configuration.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateResourceConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the resource configuration.
    member id : ::String, "id"

    # The name of the resource configuration.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the resource configuration.
    member arn : ::String, "arn"

    # The ID of the resource gateway associated with the resource
    # configuration.
    member resource_gateway_id : ::String, "resourceGatewayId"

    # The ID of the parent resource configuration of type `GROUP`.
    member resource_configuration_group_id : ::String, "resourceConfigurationGroupId"

    # The type of resource configuration. A resource configuration can be
    # one of the following types:
    #
    # - **SINGLE** - A single resource.
    # - **GROUP** - A group of resources. You must create a group resource
    #   configuration before you create a child resource configuration.
    # - **CHILD** - A single resource that is part of a group resource
    #   configuration.
    # - **ARN** - An Amazon Web Services resource.
    # - **CIDR** - A network segment, expressed as a range of IP addresses
    #   (a CIDR block). A consumer accesses the resources within the CIDR
    #   range through a `Tunnel` VPC endpoint. A CIDR resource configuration
    #   must be associated with a resource gateway whose DNS resolution is
    #   set to `IN_VPC`.
    member type_ : (AWS::VPCLattice::ResourceConfigurationType | ::String), "type", converter: AWS::VPCLattice::Converters::ResourceConfigurationType

    # The port range.
    member port_ranges : ::Array(::String), "portRanges"

    # The protocol.
    member protocol : (AWS::VPCLattice::ProtocolType | ::String), "protocol", converter: AWS::VPCLattice::Converters::ProtocolType

    # The current status of the resource configuration.
    member status : (AWS::VPCLattice::ResourceConfigurationStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ResourceConfigurationStatus

    # Identifies the resource configuration in one of the following ways:
    #
    # - **Amazon Resource Name (ARN)** - Supported resource-types that are
    #   provisioned by Amazon Web Services services, such as RDS databases,
    #   can be identified by their ARN.
    # - **Domain name** - Any domain name that is publicly resolvable.
    # - **IP address** - For IPv4 and IPv6, only IP addresses in the VPC are
    #   supported.
    member resource_configuration_definition : AWS::VPCLattice::ResourceConfigurationDefinition::Type, "resourceConfigurationDefinition", converter: AWS::VPCLattice::ResourceConfigurationDefinition

    # Specifies whether the resource configuration can be associated with a
    # sharable service network.
    member allow_association_to_shareable_service_network : ::Bool, "allowAssociationToShareableServiceNetwork"

    # The date and time that the resource configuration was created, in
    # ISO-8601 format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The reason that the request failed.
    member failure_reason : ::String, "failureReason"

    # The custom domain name for your resource configuration.
    member custom_domain_name : ::String, "customDomainName"

    # The domain name verification ID.
    member domain_verification_id : ::String, "domainVerificationId"

    # (GROUP) The group domain for a group resource configuration. Any
    # domains that you create for the child resource are subdomains of the
    # group domain. Child resources inherit the verification status of the
    # domain.
    member group_domain : ::String, "groupDomain"

    # The verification ID ARN
    member domain_verification_arn : ::String, "domainVerificationArn"

    define_shape_methods
  end

  class CreateResourceGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry a request that completed
    # successfully using the same client token and parameters, the retry
    # succeeds without performing any actions. If the parameters aren't
    # identical, the retry fails.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The name of the resource gateway.
    member name : ::String, "name", required: true

    # The ID of the VPC for the resource gateway.
    member vpc_identifier : ::String, "vpcIdentifier"

    # The IDs of the VPC subnets in which to create the resource gateway.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The IDs of the security groups to apply to the resource gateway. The
    # security groups must be in the same VPC.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # A resource gateway can have IPv4, IPv6 or dualstack addresses. The IP
    # address type of a resource gateway must be compatible with the subnets
    # of the resource gateway and the IP address type of the resource, as
    # described here:
    #
    # - **IPv4**Assign IPv4 addresses to your resource gateway network
    #   interfaces. This option is supported only if all selected subnets
    #   have IPv4 address ranges, and the resource also has an IPv4 address.
    # - **IPv6**Assign IPv6 addresses to your resource gateway network
    #   interfaces. This option is supported only if all selected subnets
    #   are IPv6 only subnets, and the resource also has an IPv6 address.
    # - **Dualstack**Assign both IPv4 and IPv6 addresses to your resource
    #   gateway network interfaces. This option is supported only if all
    #   selected subnets have both IPv4 and IPv6 address ranges, and the
    #   resource either has an IPv4 or IPv6 address.
    #
    # The IP address type of the resource gateway is independent of the IP
    # address type of the client or the VPC endpoint through which the
    # resource is accessed.
    member ip_address_type : (AWS::VPCLattice::ResourceGatewayIpAddressType | ::String), "ipAddressType", converter: AWS::VPCLattice::Converters::ResourceGatewayIpAddressType

    # The number of IPv4 addresses in each ENI for the resource gateway.
    member ipv4_addresses_per_eni : ::Int32, "ipv4AddressesPerEni"

    # Indicates how DNS is resolved for resource configurations associated
    # with this resource gateway. The default is `PUBLIC`. To change the
    # value after you create the resource gateway, use
    # `UpdateResourceGateway`.
    #
    # - `IN_VPC` - DNS resolution occurs privately within the resource
    #   gateway's VPC. DNS queries for resources behind this resource
    #   gateway resolve using the DNS resolvers defined in the VPC's DHCP
    #   option sets. Use this when your resource domain names are hosted in
    #   private Route 53 hosted zones or on-premises DNS servers reachable
    #   from the VPC. A CIDR resource configuration requires a resource
    #   gateway that uses `IN_VPC`, and an `IN_VPC` resource gateway can't
    #   be used for ARN resource configurations, so a single resource
    #   gateway can't serve both ARN and CIDR resource configurations. DNS
    #   queries for an `IN_VPC` resource gateway use UDP only, with no TCP
    #   fallback. If responses exceed 8.4 KB, DNS resolution fails. The DNS
    #   resolver must be recursive. For more information, see [Resource
    #   Config DNS
    #   Resolution](https://docs.aws.amazon.com/vpc-lattice/latest/ug/resource-gateway.html#resource-config-dns-resolution)
    #   in the *Amazon VPC Lattice User Guide*.
    # - `PUBLIC` - DNS resolution occurs against public DNS resolvers. DNS
    #   queries for resources behind this resource gateway resolve using
    #   standard public DNS. Use this when your resource domain names are
    #   publicly resolvable.
    member resource_config_dns_resolution : (AWS::VPCLattice::ResourceConfigDnsResolution | ::String), "resourceConfigDnsResolution", converter: AWS::VPCLattice::Converters::ResourceConfigDnsResolution

    # The tags for the resource gateway.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateResourceGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the resource gateway.
    member name : ::String, "name"

    # The ID of the resource gateway.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the resource gateway.
    member arn : ::String, "arn"

    # The status of the resource gateway.
    member status : (AWS::VPCLattice::ResourceGatewayStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ResourceGatewayStatus

    # The ID of the VPC.
    member vpc_identifier : ::String, "vpcIdentifier"

    # The IDs of the resource gateway subnets.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The IDs of the security groups for the resource gateway.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The type of IP address for the resource gateway.
    member ip_address_type : (AWS::VPCLattice::ResourceGatewayIpAddressType | ::String), "ipAddressType", converter: AWS::VPCLattice::Converters::ResourceGatewayIpAddressType

    # The number of IPv4 addresses in each ENI for the resource gateway.
    member ipv4_addresses_per_eni : ::Int32, "ipv4AddressesPerEni"

    # The DNS resolution type for resource configurations that are
    # associated with this resource gateway.
    member resource_config_dns_resolution : (AWS::VPCLattice::ResourceConfigDnsResolution | ::String), "resourceConfigDnsResolution", converter: AWS::VPCLattice::Converters::ResourceConfigDnsResolution

    define_shape_methods
  end

  class CreateRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the service.
    member service_identifier : ::String, "serviceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceIdentifier"}

    # **Required.**
    # The ID or ARN of the listener.
    member listener_identifier : ::String, "listenerIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "listenerIdentifier"}

    # **Required.**
    # The name of the rule. The name must be unique within the listener. The
    # valid characters are a-z, 0-9, and hyphens (-). You can't use a hyphen
    # as the first or last character, or immediately after another hyphen.
    member name : ::String, "name", required: true

    # **Required.**
    # The rule match.
    member match : AWS::VPCLattice::RuleMatch::Type, "match", converter: AWS::VPCLattice::RuleMatch, required: true

    # **Required.**
    # The priority assigned to the rule. Each rule for a specific listener
    # must have a unique priority. The lower the priority number the higher
    # the priority.
    member priority : ::Int32, "priority", required: true

    # **Required.**
    # The action for the default rule.
    member action : AWS::VPCLattice::RuleAction::Type, "action", converter: AWS::VPCLattice::RuleAction, required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry a request that completed
    # successfully using the same client token and parameters, the retry
    # succeeds without performing any actions. If the parameters aren't
    # identical, the retry fails.
    member client_token : ::String, "clientToken"

    # The tags for the rule.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the rule.
    member arn : ::String, "arn"

    # The ID of the rule.
    member id : ::String, "id"

    # The name of the rule.
    member name : ::String, "name"

    # The rule match. The `RuleMatch` must be an `HttpMatch`. This means
    # that the rule should be an exact match on HTTP constraints which are
    # made up of the HTTP method, path, and header.
    member match : AWS::VPCLattice::RuleMatch::Type, "match", converter: AWS::VPCLattice::RuleMatch

    # The priority assigned to the rule. The lower the priority number the
    # higher the priority.
    member priority : ::Int32, "priority"

    # The rule action.
    member action : AWS::VPCLattice::RuleAction::Type, "action", converter: AWS::VPCLattice::RuleAction

    define_shape_methods
  end

  class CreateServiceNetworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the service network. The name must be unique to the
    # account. The valid characters are a-z, 0-9, and hyphens (-). You can't
    # use a hyphen as the first or last character, or immediately after
    # another hyphen.
    member name : ::String, "name", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry a request that completed
    # successfully using the same client token and parameters, the retry
    # succeeds without performing any actions. If the parameters aren't
    # identical, the retry fails.
    member client_token : ::String, "clientToken"

    # The type of IAM policy.
    #
    # - `NONE`: The resource does not use an IAM policy. This is the
    #   default.
    # - `AWS_IAM`: The resource uses an IAM policy. When this type is used,
    #   auth is enabled and an auth policy is required.
    member auth_type : (AWS::VPCLattice::AuthType | ::String), "authType", converter: AWS::VPCLattice::Converters::AuthType

    # The tags for the service network.
    member tags : ::Hash(::String, ::String), "tags"

    # Specify if the service network should be enabled for sharing.
    member sharing_config : AWS::VPCLattice::SharingConfig, "sharingConfig"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateServiceNetworkResourceAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry a request that completed
    # successfully using the same client token and parameters, the retry
    # succeeds without performing any actions. If the parameters aren't
    # identical, the retry fails.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The ID of the resource configuration to associate with the service
    # network.
    member resource_configuration_identifier : ::String, "resourceConfigurationIdentifier", required: true

    # **Required.**
    # The ID of the service network to associate with the resource
    # configuration.
    member service_network_identifier : ::String, "serviceNetworkIdentifier", required: true

    # Indicates if private DNS is enabled for the service network resource
    # association.
    member private_dns_enabled : ::Bool, "privateDnsEnabled"

    # A key-value pair to associate with a resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateServiceNetworkResourceAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the association.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the association.
    member arn : ::String, "arn"

    # The status of the association.
    member status : (AWS::VPCLattice::ServiceNetworkResourceAssociationStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ServiceNetworkResourceAssociationStatus

    # The ID of the account that created the association.
    member created_by : ::String, "createdBy"

    # Indicates if private DNS is is enabled for the service network
    # resource association.
    member private_dns_enabled : ::Bool, "privateDnsEnabled"

    define_shape_methods
  end

  class CreateServiceNetworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the service network.
    member id : ::String, "id"

    # The name of the service network.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the service network.
    member arn : ::String, "arn"

    # Specifies if the service network is enabled for sharing.
    member sharing_config : AWS::VPCLattice::SharingConfig, "sharingConfig"

    # The type of IAM policy.
    member auth_type : (AWS::VPCLattice::AuthType | ::String), "authType", converter: AWS::VPCLattice::Converters::AuthType

    define_shape_methods
  end

  class CreateServiceNetworkServiceAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the service.
    member service_identifier : ::String, "serviceIdentifier", required: true

    # **Required.**
    # The ID or ARN of the service network. You must use an ARN if the
    # resources are in different accounts.
    member service_network_identifier : ::String, "serviceNetworkIdentifier", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry a request that completed
    # successfully using the same client token and parameters, the retry
    # succeeds without performing any actions. If the parameters aren't
    # identical, the retry fails.
    member client_token : ::String, "clientToken"

    # The tags for the association.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateServiceNetworkServiceAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the association.
    member id : ::String, "id"

    # The association status.
    member status : (AWS::VPCLattice::ServiceNetworkServiceAssociationStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ServiceNetworkServiceAssociationStatus

    # The Amazon Resource Name (ARN) of the association.
    member arn : ::String, "arn"

    # The account that created the association.
    member created_by : ::String, "createdBy"

    # The custom domain name of the service.
    member custom_domain_name : ::String, "customDomainName"

    # The DNS name of the service.
    member dns_entry : AWS::VPCLattice::DnsEntry, "dnsEntry"

    define_shape_methods
  end

  class CreateServiceNetworkVpcAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the service network. You must use an ARN if the
    # resources are in different accounts.
    member service_network_identifier : ::String, "serviceNetworkIdentifier", required: true

    # **Required.**
    # The ID of the VPC.
    member vpc_identifier : ::String, "vpcIdentifier", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry a request that completed
    # successfully using the same client token and parameters, the retry
    # succeeds without performing any actions. If the parameters aren't
    # identical, the retry fails.
    member client_token : ::String, "clientToken"

    # Indicates if private DNS is enabled for the VPC association.
    member private_dns_enabled : ::Bool, "privateDnsEnabled"

    # The IDs of the security groups. Security groups aren't added by
    # default. You can add a security group to apply network level controls
    # to control which resources in a VPC are allowed to access the service
    # network and its services. For more information, see [Control traffic
    # to resources using security
    # groups](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_SecurityGroups.html)
    # in the *Amazon VPC User Guide*.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The tags for the association.
    member tags : ::Hash(::String, ::String), "tags"

    # DNS options for the service network VPC association.
    member dns_options : AWS::VPCLattice::DnsOptions, "dnsOptions"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateServiceNetworkVpcAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the association.
    member id : ::String, "id"

    # The association status.
    member status : (AWS::VPCLattice::ServiceNetworkVpcAssociationStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ServiceNetworkVpcAssociationStatus

    # The Amazon Resource Name (ARN) of the association.
    member arn : ::String, "arn"

    # The account that created the association.
    member created_by : ::String, "createdBy"

    # The IDs of the security groups.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # Indicates if private DNS is enabled for the VPC association.
    member private_dns_enabled : ::Bool, "privateDnsEnabled"

    member dns_options : AWS::VPCLattice::DnsOptions, "dnsOptions"

    define_shape_methods
  end

  class CreateServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the service. The name must be unique within the account.
    # The valid characters are a-z, 0-9, and hyphens (-). You can't use a
    # hyphen as the first or last character, or immediately after another
    # hyphen.
    member name : ::String, "name", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry a request that completed
    # successfully using the same client token and parameters, the retry
    # succeeds without performing any actions. If the parameters aren't
    # identical, the retry fails.
    member client_token : ::String, "clientToken"

    # The tags for the service.
    member tags : ::Hash(::String, ::String), "tags"

    # The custom domain name of the service.
    member custom_domain_name : ::String, "customDomainName"

    # The Amazon Resource Name (ARN) of the certificate.
    member certificate_arn : ::String, "certificateArn"

    # The type of IAM policy.
    #
    # - `NONE`: The resource does not use an IAM policy. This is the
    #   default.
    # - `AWS_IAM`: The resource uses an IAM policy. When this type is used,
    #   auth is enabled and an auth policy is required.
    member auth_type : (AWS::VPCLattice::AuthType | ::String), "authType", converter: AWS::VPCLattice::Converters::AuthType

    # The amount of time, in seconds, that a connection can remain idle (no
    # data sent) before VPC Lattice closes it. The valid range is 60 to 600
    # seconds. If you don't specify a value, the default is 60 seconds. This
    # setting does not change the maximum connection duration of 10 minutes;
    # connections are still closed when they reach that limit.
    member idle_timeout_seconds : ::Int32, "idleTimeoutSeconds"

    # The maximum amount of time, in seconds, that a request to the service
    # can take, including a streamed response, before VPC Lattice ends it.
    # The valid range is 60 to 1800 seconds (1 to 30 minutes). If you don't
    # specify a value, the default is 900 seconds (15 minutes). This setting
    # applies to HTTP and HTTPS listeners and has no effect on TLS
    # passthrough listeners.
    member max_request_duration_seconds : ::Int32, "maxRequestDurationSeconds"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the service.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the service.
    member arn : ::String, "arn"

    # The name of the service.
    member name : ::String, "name"

    # The custom domain name of the service.
    member custom_domain_name : ::String, "customDomainName"

    # The Amazon Resource Name (ARN) of the certificate.
    member certificate_arn : ::String, "certificateArn"

    # The status. If the status is `CREATE_FAILED`, you must delete and
    # recreate the service.
    member status : (AWS::VPCLattice::ServiceStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ServiceStatus

    # The type of IAM policy.
    member auth_type : (AWS::VPCLattice::AuthType | ::String), "authType", converter: AWS::VPCLattice::Converters::AuthType

    # The amount of time, in seconds, that a connection can remain idle
    # before VPC Lattice closes it.
    member idle_timeout_seconds : ::Int32, "idleTimeoutSeconds"

    # The maximum amount of time, in seconds, that a request to the service
    # can take before VPC Lattice ends it.
    member max_request_duration_seconds : ::Int32, "maxRequestDurationSeconds"

    # The public DNS name of the service.
    member dns_entry : AWS::VPCLattice::DnsEntry, "dnsEntry"

    define_shape_methods
  end

  class CreateTargetGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the target group. The name must be unique within the
    # account. The valid characters are a-z, 0-9, and hyphens (-). You can't
    # use a hyphen as the first or last character, or immediately after
    # another hyphen.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of target group.
    member type_ : (AWS::VPCLattice::TargetGroupType | ::String), "type", converter: AWS::VPCLattice::Converters::TargetGroupType, required: true

    # The target group configuration.
    member config : AWS::VPCLattice::TargetGroupConfig, "config"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry a request that completed
    # successfully using the same client token and parameters, the retry
    # succeeds without performing any actions. If the parameters aren't
    # identical, the retry fails.
    member client_token : ::String, "clientToken"

    # The tags for the target group.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateTargetGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the target group.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the target group.
    member arn : ::String, "arn"

    # The name of the target group.
    member name : ::String, "name"

    # The type of target group.
    member type_ : (AWS::VPCLattice::TargetGroupType | ::String), "type", converter: AWS::VPCLattice::Converters::TargetGroupType

    # The target group configuration.
    member config : AWS::VPCLattice::TargetGroupConfig, "config"

    # The status. You can retry the operation if the status is
    # `CREATE_FAILED`. However, if you retry it while the status is
    # `CREATE_IN_PROGRESS`, there is no change in the status.
    member status : (AWS::VPCLattice::TargetGroupStatus | ::String), "status", converter: AWS::VPCLattice::Converters::TargetGroupStatus

    define_shape_methods
  end

  class DeleteAccessLogSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the access log subscription.
    member access_log_subscription_identifier : ::String, "accessLogSubscriptionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "accessLogSubscriptionIdentifier"}

    define_shape_methods
  end

  class DeleteAccessLogSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAuthPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the resource.
    member resource_identifier : ::String, "resourceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceIdentifier"}

    define_shape_methods
  end

  class DeleteAuthPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDomainVerificationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the domain verification to delete.
    member domain_verification_identifier : ::String, "domainVerificationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "domainVerificationIdentifier"}

    define_shape_methods
  end

  class DeleteDomainVerificationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteListenerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the service.
    member service_identifier : ::String, "serviceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceIdentifier"}

    # **Required.**
    # The ID or ARN of the listener.
    member listener_identifier : ::String, "listenerIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "listenerIdentifier"}

    define_shape_methods
  end

  class DeleteListenerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteResourceConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the resource configuration.
    member resource_configuration_identifier : ::String, "resourceConfigurationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceConfigurationIdentifier"}

    define_shape_methods
  end

  class DeleteResourceConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteResourceEndpointAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the association.
    member resource_endpoint_association_identifier : ::String, "resourceEndpointAssociationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceEndpointAssociationIdentifier"}

    define_shape_methods
  end

  class DeleteResourceEndpointAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the association.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the association.
    member arn : ::String, "arn"

    # The ID of the resource configuration.
    member resource_configuration_id : ::String, "resourceConfigurationId"

    # The Amazon Resource Name (ARN) of the resource configuration
    # associated with the VPC endpoint of type resource.
    member resource_configuration_arn : ::String, "resourceConfigurationArn"

    # The ID of the resource VPC endpoint that is associated with the
    # resource configuration.
    member vpc_endpoint_id : ::String, "vpcEndpointId"

    define_shape_methods
  end

  class DeleteResourceGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the resource gateway.
    member resource_gateway_identifier : ::String, "resourceGatewayIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceGatewayIdentifier"}

    define_shape_methods
  end

  class DeleteResourceGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the resource gateway.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the resource gateway.
    member arn : ::String, "arn"

    # The name of the resource gateway.
    member name : ::String, "name"

    # The status of the resource gateway.
    member status : (AWS::VPCLattice::ResourceGatewayStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ResourceGatewayStatus

    define_shape_methods
  end

  class DeleteResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class DeleteResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the service.
    member service_identifier : ::String, "serviceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceIdentifier"}

    # **Required.**
    # The ID or ARN of the listener.
    member listener_identifier : ::String, "listenerIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "listenerIdentifier"}

    # **Required.**
    # The ID or ARN of the rule.
    member rule_identifier : ::String, "ruleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ruleIdentifier"}

    define_shape_methods
  end

  class DeleteRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteServiceNetworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the service network.
    member service_network_identifier : ::String, "serviceNetworkIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceNetworkIdentifier"}

    define_shape_methods
  end

  class DeleteServiceNetworkResourceAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the association.
    member service_network_resource_association_identifier : ::String, "serviceNetworkResourceAssociationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceNetworkResourceAssociationIdentifier"}

    define_shape_methods
  end

  class DeleteServiceNetworkResourceAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the association.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the association.
    member arn : ::String, "arn"

    # The status of the association.
    member status : (AWS::VPCLattice::ServiceNetworkResourceAssociationStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ServiceNetworkResourceAssociationStatus

    define_shape_methods
  end

  class DeleteServiceNetworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteServiceNetworkServiceAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the association.
    member service_network_service_association_identifier : ::String, "serviceNetworkServiceAssociationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceNetworkServiceAssociationIdentifier"}

    define_shape_methods
  end

  class DeleteServiceNetworkServiceAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the association.
    member id : ::String, "id"

    # The status. You can retry the operation if the status is
    # `DELETE_FAILED`. However, if you retry it when the status is
    # `DELETE_IN_PROGRESS`, there is no change in the status.
    member status : (AWS::VPCLattice::ServiceNetworkServiceAssociationStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ServiceNetworkServiceAssociationStatus

    # The Amazon Resource Name (ARN) of the association.
    member arn : ::String, "arn"

    define_shape_methods
  end

  class DeleteServiceNetworkVpcAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the association.
    member service_network_vpc_association_identifier : ::String, "serviceNetworkVpcAssociationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceNetworkVpcAssociationIdentifier"}

    define_shape_methods
  end

  class DeleteServiceNetworkVpcAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the association.
    member id : ::String, "id"

    # The status. You can retry the operation if the status is
    # `DELETE_FAILED`. However, if you retry it while the status is
    # `DELETE_IN_PROGRESS`, there is no change in the status.
    member status : (AWS::VPCLattice::ServiceNetworkVpcAssociationStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ServiceNetworkVpcAssociationStatus

    # The Amazon Resource Name (ARN) of the association.
    member arn : ::String, "arn"

    define_shape_methods
  end

  class DeleteServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the service.
    member service_identifier : ::String, "serviceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceIdentifier"}

    define_shape_methods
  end

  class DeleteServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the service.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the service.
    member arn : ::String, "arn"

    # The name of the service.
    member name : ::String, "name"

    # The status. You can retry the operation if the status is
    # `DELETE_FAILED`. However, if you retry it while the status is
    # `DELETE_IN_PROGRESS`, the status doesn't change.
    member status : (AWS::VPCLattice::ServiceStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ServiceStatus

    define_shape_methods
  end

  class DeleteTargetGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the target group.
    member target_group_identifier : ::String, "targetGroupIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "targetGroupIdentifier"}

    define_shape_methods
  end

  class DeleteTargetGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the target group.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the target group.
    member arn : ::String, "arn"

    # The status. You can retry the operation if the status is
    # `DELETE_FAILED`. However, if you retry it while the status is
    # `DELETE_IN_PROGRESS`, the status doesn't change.
    member status : (AWS::VPCLattice::TargetGroupStatus | ::String), "status", converter: AWS::VPCLattice::Converters::TargetGroupStatus

    define_shape_methods
  end

  class DeregisterTargetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the target group.
    member target_group_identifier : ::String, "targetGroupIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "targetGroupIdentifier"}

    # **Required.**
    # The targets to deregister.
    member targets : ::Array(AWS::VPCLattice::Target), "targets", required: true

    define_shape_methods
  end

  class DeregisterTargetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The targets that were successfully deregistered.
    member successful : ::Array(AWS::VPCLattice::Target), "successful"

    # The targets that the operation couldn't deregister.
    member unsuccessful : ::Array(AWS::VPCLattice::TargetFailure), "unsuccessful"

    define_shape_methods
  end

  # Describes the DNS information of a service.
  class DnsEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The domain name of the service.
    member domain_name : ::String, "domainName"

    # The ID of the hosted zone.
    member hosted_zone_id : ::String, "hostedZoneId"

    define_shape_methods
  end

  # The DNS configuration options.
  class DnsOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The preference for which private domains have a private hosted zone
    # created for and associated with the specified VPC. Only supported when
    # private DNS is enabled and when the VPC endpoint type is
    # ServiceNetwork or Resource.
    #
    # - `ALL_DOMAINS` - VPC Lattice provisions private hosted zones for all
    #   custom domain names.
    # - `VERIFIED_DOMAINS_ONLY` - VPC Lattice provisions a private hosted
    #   zone only if custom domain name has been verified by the provider.
    # - `VERIFIED_DOMAINS_AND_SPECIFIED_DOMAINS` - VPC Lattice provisions
    #   private hosted zones for all verified custom domain names and other
    #   domain names that the resource consumer specifies. The resource
    #   consumer specifies the domain names in the
    #   privateDnsSpecifiedDomains parameter.
    # - `SPECIFIED_DOMAINS_ONLY` - VPC Lattice provisions a private hosted
    #   zone for domain names specified by the resource consumer. The
    #   resource consumer specifies the domain names in the
    #   privateDnsSpecifiedDomains parameter.
    member private_dns_preference : (AWS::VPCLattice::PrivateDnsPreference | ::String), "privateDnsPreference", converter: AWS::VPCLattice::Converters::PrivateDnsPreference

    # Indicates which of the private domains to create private hosted zones
    # for and associate with the specified VPC. Only supported when private
    # DNS is enabled and the private DNS preference is
    # `VERIFIED_DOMAINS_AND_SPECIFIED_DOMAINS` or `SPECIFIED_DOMAINS_ONLY`.
    member private_dns_specified_domains : ::Array(::String), "privateDnsSpecifiedDomains"

    define_shape_methods
  end

  # The DNS name of the resource.
  class DnsResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The domain name of the resource.
    member domain_name : ::String, "domainName"

    # The type of IP address. Dualstack is currently not supported.
    member ip_address_type : (AWS::VPCLattice::ResourceConfigurationIpAddressType | ::String), "ipAddressType", converter: AWS::VPCLattice::Converters::ResourceConfigurationIpAddressType

    define_shape_methods
  end

  # Summary information about a domain verification.
  class DomainVerificationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the domain verification.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the domain verification.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The domain name being verified.
    member domain_name : ::String, "domainName", required: true

    # **Required.**
    # The current status of the domain verification process.
    member status : (AWS::VPCLattice::VerificationStatus | ::String), "status", converter: AWS::VPCLattice::Converters::VerificationStatus, required: true

    # **Required.**
    # The date and time that the domain verification was created, in
    # ISO-8601 format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The TXT record configuration used for domain verification.
    member txt_method_config : AWS::VPCLattice::TxtMethodConfig, "txtMethodConfig"

    # The date and time that the domain was last successfully verified, in
    # ISO-8601 format.
    member last_verified_time : ::Time, "lastVerifiedTime", converter: AWS::JSON::DateTimeStringConverter

    # The tags associated with the domain verification.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Describes an action that returns a custom HTTP response.
  class FixedResponseAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The HTTP response code. Only `404` and `500` status codes are
    # supported.
    member status_code : ::Int32, "statusCode", required: true

    define_shape_methods
  end

  # Describes a forward action. You can use forward actions to route
  # requests to one or more target groups.
  class ForwardAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The target groups. Traffic matching the rule is forwarded to the
    # specified target groups. With forward actions, you can assign a weight
    # that controls the prioritization and selection of each target group.
    # This means that requests are distributed to individual target groups
    # based on their weights. For example, if two target groups have the
    # same weight, each target group receives half of the traffic.
    #
    # The default value is 1. This means that if only one target group is
    # provided, there is no need to set the weight; 100% of the traffic goes
    # to that target group.
    member target_groups : ::Array(AWS::VPCLattice::WeightedTargetGroup), "targetGroups", required: true

    define_shape_methods
  end

  class GetAccessLogSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the access log subscription.
    member access_log_subscription_identifier : ::String, "accessLogSubscriptionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "accessLogSubscriptionIdentifier"}

    define_shape_methods
  end

  class GetAccessLogSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the access log subscription.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the access log subscription.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the service network or service.
    member resource_id : ::String, "resourceId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the service network or service.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the access log destination.
    member destination_arn : ::String, "destinationArn", required: true

    # **Required.**
    # The date and time that the access log subscription was created, in
    # ISO-8601 format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time that the access log subscription was last updated,
    # in ISO-8601 format.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The log type for the service network.
    member service_network_log_type : (AWS::VPCLattice::ServiceNetworkLogType | ::String), "serviceNetworkLogType", converter: AWS::VPCLattice::Converters::ServiceNetworkLogType

    define_shape_methods
  end

  class GetAuthPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the service network or service.
    member resource_identifier : ::String, "resourceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceIdentifier"}

    define_shape_methods
  end

  class GetAuthPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The auth policy.
    member policy : ::String, "policy"

    # The state of the auth policy. The auth policy is only active when the
    # auth type is set to `AWS_IAM`. If you provide a policy, then
    # authentication and authorization decisions are made based on this
    # policy and the client's IAM policy. If the auth type is `NONE`, then
    # any auth policy that you provide remains inactive. For more
    # information, see [Create a service
    # network](https://docs.aws.amazon.com/vpc-lattice/latest/ug/service-networks.html#create-service-network)
    # in the *Amazon VPC Lattice User Guide*.
    member state : (AWS::VPCLattice::AuthPolicyState | ::String), "state", converter: AWS::VPCLattice::Converters::AuthPolicyState

    # The date and time that the auth policy was created, in ISO-8601
    # format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time that the auth policy was last updated, in ISO-8601
    # format.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetDomainVerificationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the domain verification to retrieve.
    member domain_verification_identifier : ::String, "domainVerificationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "domainVerificationIdentifier"}

    define_shape_methods
  end

  class GetDomainVerificationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the domain verification.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the domain verification.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The domain name being verified.
    member domain_name : ::String, "domainName", required: true

    # **Required.**
    # The current status of the domain verification process.
    member status : (AWS::VPCLattice::VerificationStatus | ::String), "status", converter: AWS::VPCLattice::Converters::VerificationStatus, required: true

    # **Required.**
    # The date and time that the domain verification was created, in
    # ISO-8601 format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The TXT record configuration used for domain verification.
    member txt_method_config : AWS::VPCLattice::TxtMethodConfig, "txtMethodConfig"

    # The date and time that the domain was last successfully verified, in
    # ISO-8601 format.
    member last_verified_time : ::Time, "lastVerifiedTime", converter: AWS::JSON::DateTimeStringConverter

    # The tags associated with the domain verification.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetListenerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the service.
    member service_identifier : ::String, "serviceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceIdentifier"}

    # **Required.**
    # The ID or ARN of the listener.
    member listener_identifier : ::String, "listenerIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "listenerIdentifier"}

    define_shape_methods
  end

  class GetListenerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the listener.
    member arn : ::String, "arn"

    # The ID of the listener.
    member id : ::String, "id"

    # The name of the listener.
    member name : ::String, "name"

    # The listener protocol.
    member protocol : (AWS::VPCLattice::ListenerProtocol | ::String), "protocol", converter: AWS::VPCLattice::Converters::ListenerProtocol

    # The listener port.
    member port : ::Int32, "port"

    # The Amazon Resource Name (ARN) of the service.
    member service_arn : ::String, "serviceArn"

    # The ID of the service.
    member service_id : ::String, "serviceId"

    # The actions for the default listener rule.
    member default_action : AWS::VPCLattice::RuleAction::Type, "defaultAction", converter: AWS::VPCLattice::RuleAction

    # The date and time that the listener was created, in ISO-8601 format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time that the listener was last updated, in ISO-8601
    # format.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetResourceConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource configuration.
    member resource_configuration_identifier : ::String, "resourceConfigurationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceConfigurationIdentifier"}

    define_shape_methods
  end

  class GetResourceConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the resource configuration.
    member id : ::String, "id"

    # The name of the resource configuration.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the resource configuration.
    member arn : ::String, "arn"

    # The ID of the resource gateway used to connect to the resource
    # configuration in a given VPC. You can specify the resource gateway
    # identifier only for resource configurations with type SINGLE, GROUP,
    # ARN, or CIDR.
    member resource_gateway_id : ::String, "resourceGatewayId"

    # The ID of the group resource configuration.
    member resource_configuration_group_id : ::String, "resourceConfigurationGroupId"

    # The type of resource configuration.
    #
    # - `SINGLE` - A single resource.
    # - `GROUP` - A group of resources.
    # - `CHILD` - A single resource that is part of a group resource
    #   configuration.
    # - `ARN` - An Amazon Web Services resource.
    # - `CIDR` - A network segment (a range of IP addresses) accessed
    #   through a `Tunnel` VPC endpoint.
    member type_ : (AWS::VPCLattice::ResourceConfigurationType | ::String), "type", converter: AWS::VPCLattice::Converters::ResourceConfigurationType

    # Specifies whether the resource configuration is associated with a
    # sharable service network.
    member allow_association_to_shareable_service_network : ::Bool, "allowAssociationToShareableServiceNetwork"

    # The TCP port ranges that a consumer can use to access a resource
    # configuration. You can separate port ranges with a comma. Example:
    # 1-65535 or 1,2,22-30
    member port_ranges : ::Array(::String), "portRanges"

    # The TCP protocol accepted by the specified resource configuration.
    member protocol : (AWS::VPCLattice::ProtocolType | ::String), "protocol", converter: AWS::VPCLattice::Converters::ProtocolType

    # The custom domain name of the resource configuration.
    member custom_domain_name : ::String, "customDomainName"

    # The status of the resource configuration.
    member status : (AWS::VPCLattice::ResourceConfigurationStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ResourceConfigurationStatus

    # The resource configuration.
    member resource_configuration_definition : AWS::VPCLattice::ResourceConfigurationDefinition::Type, "resourceConfigurationDefinition", converter: AWS::VPCLattice::ResourceConfigurationDefinition

    # The date and time that the resource configuration was created, in
    # ISO-8601 format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # Indicates whether the resource configuration was created and is
    # managed by Amazon.
    member amazon_managed : ::Bool, "amazonManaged"

    # The reason the create-resource-configuration request failed.
    member failure_reason : ::String, "failureReason"

    # The most recent date and time that the resource configuration was
    # updated, in ISO-8601 format.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The domain verification ID.
    member domain_verification_id : ::String, "domainVerificationId"

    # The ARN of the domain verification.
    member domain_verification_arn : ::String, "domainVerificationArn"

    # The domain verification status.
    member domain_verification_status : (AWS::VPCLattice::VerificationStatus | ::String), "domainVerificationStatus", converter: AWS::VPCLattice::Converters::VerificationStatus

    # (GROUP) The group domain for a group resource configuration. Any
    # domains that you create for the child resource are subdomains of the
    # group domain. Child resources inherit the verification status of the
    # domain.
    member group_domain : ::String, "groupDomain"

    define_shape_methods
  end

  class GetResourceGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource gateway.
    member resource_gateway_identifier : ::String, "resourceGatewayIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceGatewayIdentifier"}

    define_shape_methods
  end

  class GetResourceGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the resource gateway.
    member name : ::String, "name"

    # The ID of the resource gateway.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the resource gateway.
    member arn : ::String, "arn"

    # The status for the resource gateway.
    member status : (AWS::VPCLattice::ResourceGatewayStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ResourceGatewayStatus

    # The ID of the VPC for the resource gateway.
    member vpc_id : ::String, "vpcId"

    # The IDs of the VPC subnets for resource gateway.
    member subnet_ids : ::Array(::String), "subnetIds"

    # Indicates whether the resource gateway is managed by an Amazon Web
    # Services service.
    member service_managed : ::Bool, "serviceManaged"

    # The Amazon Web Services service that manages the resource gateway.
    member managed_by : ::String, "managedBy"

    # The security group IDs associated with the resource gateway.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The type of IP address for the resource gateway.
    member ip_address_type : (AWS::VPCLattice::ResourceGatewayIpAddressType | ::String), "ipAddressType", converter: AWS::VPCLattice::Converters::ResourceGatewayIpAddressType

    # The number of IPv4 addresses in each ENI for the resource gateway.
    member ipv4_addresses_per_eni : ::Int32, "ipv4AddressesPerEni"

    # The DNS resolution type for resource configurations that are
    # associated with this resource gateway.
    member resource_config_dns_resolution : (AWS::VPCLattice::ResourceConfigDnsResolution | ::String), "resourceConfigDnsResolution", converter: AWS::VPCLattice::Converters::ResourceConfigDnsResolution

    # The date and time that the resource gateway was created, in ISO-8601
    # format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time that the resource gateway was last updated, in
    # ISO-8601 format.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the service network or service.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class GetResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An IAM policy.
    member policy : ::String, "policy"

    define_shape_methods
  end

  class GetRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the service.
    member service_identifier : ::String, "serviceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceIdentifier"}

    # **Required.**
    # The ID or ARN of the listener.
    member listener_identifier : ::String, "listenerIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "listenerIdentifier"}

    # **Required.**
    # The ID or ARN of the listener rule.
    member rule_identifier : ::String, "ruleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ruleIdentifier"}

    define_shape_methods
  end

  class GetRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the listener.
    member arn : ::String, "arn"

    # The ID of the listener.
    member id : ::String, "id"

    # The name of the listener.
    member name : ::String, "name"

    # Indicates whether this is the default rule.
    member is_default : ::Bool, "isDefault"

    # The rule match.
    member match : AWS::VPCLattice::RuleMatch::Type, "match", converter: AWS::VPCLattice::RuleMatch

    # The priority level for the specified rule.
    member priority : ::Int32, "priority"

    # The action for the default rule.
    member action : AWS::VPCLattice::RuleAction::Type, "action", converter: AWS::VPCLattice::RuleAction

    # The date and time that the listener rule was created, in ISO-8601
    # format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time that the listener rule was last updated, in ISO-8601
    # format.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetServiceNetworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the service network.
    member service_network_identifier : ::String, "serviceNetworkIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceNetworkIdentifier"}

    define_shape_methods
  end

  class GetServiceNetworkResourceAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the association.
    member service_network_resource_association_identifier : ::String, "serviceNetworkResourceAssociationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceNetworkResourceAssociationIdentifier"}

    define_shape_methods
  end

  class GetServiceNetworkResourceAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the association.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the association.
    member arn : ::String, "arn"

    # The status of the association.
    member status : (AWS::VPCLattice::ServiceNetworkResourceAssociationStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ServiceNetworkResourceAssociationStatus

    # The account that created the association.
    member created_by : ::String, "createdBy"

    # The date and time that the association was created, in ISO-8601
    # format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The ID of the resource configuration that is associated with the
    # service network.
    member resource_configuration_id : ::String, "resourceConfigurationId"

    # The Amazon Resource Name (ARN) of the association.
    member resource_configuration_arn : ::String, "resourceConfigurationArn"

    # The name of the resource configuration that is associated with the
    # service network.
    member resource_configuration_name : ::String, "resourceConfigurationName"

    # The ID of the service network that is associated with the resource
    # configuration.
    member service_network_id : ::String, "serviceNetworkId"

    # The Amazon Resource Name (ARN) of the service network that is
    # associated with the resource configuration.
    member service_network_arn : ::String, "serviceNetworkArn"

    # The name of the service network that is associated with the resource
    # configuration.
    member service_network_name : ::String, "serviceNetworkName"

    # The reason the association request failed.
    member failure_reason : ::String, "failureReason"

    # The failure code.
    member failure_code : ::String, "failureCode"

    # The most recent date and time that the association was updated, in
    # ISO-8601 format.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The private DNS entry for the service. This entry includes only the
    # domain name.
    member private_dns_entry : AWS::VPCLattice::DnsEntry, "privateDnsEntry"

    # Indicates if private DNS is enabled in the service network resource
    # association.
    member private_dns_enabled : ::Bool, "privateDnsEnabled"

    # The DNS entry for the service.
    member dns_entry : AWS::VPCLattice::DnsEntry, "dnsEntry"

    # Indicates whether the association is managed by Amazon.
    member is_managed_association : ::Bool, "isManagedAssociation"

    # The domain verification status in the service network resource
    # association.
    member domain_verification_status : (AWS::VPCLattice::VerificationStatus | ::String), "domainVerificationStatus", converter: AWS::VPCLattice::Converters::VerificationStatus

    define_shape_methods
  end

  class GetServiceNetworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the service network.
    member id : ::String, "id"

    # The name of the service network.
    member name : ::String, "name"

    # The date and time that the service network was created, in ISO-8601
    # format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time of the last update, in ISO-8601 format.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The Amazon Resource Name (ARN) of the service network.
    member arn : ::String, "arn"

    # The type of IAM policy.
    member auth_type : (AWS::VPCLattice::AuthType | ::String), "authType", converter: AWS::VPCLattice::Converters::AuthType

    # Specifies if the service network is enabled for sharing.
    member sharing_config : AWS::VPCLattice::SharingConfig, "sharingConfig"

    # The number of VPCs associated with the service network.
    member number_of_associated_vp_cs : ::Int64, "numberOfAssociatedVPCs"

    # The number of services associated with the service network.
    member number_of_associated_services : ::Int64, "numberOfAssociatedServices"

    define_shape_methods
  end

  class GetServiceNetworkServiceAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the association.
    member service_network_service_association_identifier : ::String, "serviceNetworkServiceAssociationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceNetworkServiceAssociationIdentifier"}

    define_shape_methods
  end

  class GetServiceNetworkServiceAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the service network and service association.
    member id : ::String, "id"

    # The status of the association.
    member status : (AWS::VPCLattice::ServiceNetworkServiceAssociationStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ServiceNetworkServiceAssociationStatus

    # The Amazon Resource Name (ARN) of the association.
    member arn : ::String, "arn"

    # The account that created the association.
    member created_by : ::String, "createdBy"

    # The date and time that the association was created, in ISO-8601
    # format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The ID of the service.
    member service_id : ::String, "serviceId"

    # The name of the service.
    member service_name : ::String, "serviceName"

    # The Amazon Resource Name (ARN) of the service.
    member service_arn : ::String, "serviceArn"

    # The ID of the service network.
    member service_network_id : ::String, "serviceNetworkId"

    # The name of the service network.
    member service_network_name : ::String, "serviceNetworkName"

    # The Amazon Resource Name (ARN) of the service network.
    member service_network_arn : ::String, "serviceNetworkArn"

    # The DNS name of the service.
    member dns_entry : AWS::VPCLattice::DnsEntry, "dnsEntry"

    # The custom domain name of the service.
    member custom_domain_name : ::String, "customDomainName"

    # The failure message.
    member failure_message : ::String, "failureMessage"

    # The failure code.
    member failure_code : ::String, "failureCode"

    define_shape_methods
  end

  class GetServiceNetworkVpcAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the association.
    member service_network_vpc_association_identifier : ::String, "serviceNetworkVpcAssociationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceNetworkVpcAssociationIdentifier"}

    define_shape_methods
  end

  class GetServiceNetworkVpcAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the association.
    member id : ::String, "id"

    # The status of the association.
    member status : (AWS::VPCLattice::ServiceNetworkVpcAssociationStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ServiceNetworkVpcAssociationStatus

    # The Amazon Resource Name (ARN) of the association.
    member arn : ::String, "arn"

    # The account that created the association.
    member created_by : ::String, "createdBy"

    # The date and time that the association was created, in ISO-8601
    # format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The ID of the service network.
    member service_network_id : ::String, "serviceNetworkId"

    # The name of the service network.
    member service_network_name : ::String, "serviceNetworkName"

    # The Amazon Resource Name (ARN) of the service network.
    member service_network_arn : ::String, "serviceNetworkArn"

    # The ID of the VPC.
    member vpc_id : ::String, "vpcId"

    # The IDs of the security groups.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # Indicates if private DNS is enabled in the VPC association.
    member private_dns_enabled : ::Bool, "privateDnsEnabled"

    # The failure message.
    member failure_message : ::String, "failureMessage"

    # The failure code.
    member failure_code : ::String, "failureCode"

    # The date and time that the association was last updated, in ISO-8601
    # format.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # DNS options for the service network VPC association.
    member dns_options : AWS::VPCLattice::DnsOptions, "dnsOptions"

    define_shape_methods
  end

  class GetServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the service.
    member service_identifier : ::String, "serviceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceIdentifier"}

    define_shape_methods
  end

  class GetServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the service.
    member id : ::String, "id"

    # The name of the service.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the service.
    member arn : ::String, "arn"

    # The date and time that the service was created, in ISO-8601 format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time that the service was last updated, in ISO-8601
    # format.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The DNS name of the service.
    member dns_entry : AWS::VPCLattice::DnsEntry, "dnsEntry"

    # The custom domain name of the service.
    member custom_domain_name : ::String, "customDomainName"

    # The Amazon Resource Name (ARN) of the certificate.
    member certificate_arn : ::String, "certificateArn"

    # The status of the service.
    member status : (AWS::VPCLattice::ServiceStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ServiceStatus

    # The type of IAM policy.
    member auth_type : (AWS::VPCLattice::AuthType | ::String), "authType", converter: AWS::VPCLattice::Converters::AuthType

    # The amount of time, in seconds, that a connection can remain idle
    # before VPC Lattice closes it.
    member idle_timeout_seconds : ::Int32, "idleTimeoutSeconds"

    # The maximum amount of time, in seconds, that a request to the service
    # can take before VPC Lattice ends it.
    member max_request_duration_seconds : ::Int32, "maxRequestDurationSeconds"

    # The failure code.
    member failure_code : ::String, "failureCode"

    # The failure message.
    member failure_message : ::String, "failureMessage"

    define_shape_methods
  end

  class GetTargetGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the target group.
    member target_group_identifier : ::String, "targetGroupIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "targetGroupIdentifier"}

    define_shape_methods
  end

  class GetTargetGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the target group.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the target group.
    member arn : ::String, "arn"

    # The name of the target group.
    member name : ::String, "name"

    # The target group type.
    member type_ : (AWS::VPCLattice::TargetGroupType | ::String), "type", converter: AWS::VPCLattice::Converters::TargetGroupType

    # The target group configuration.
    member config : AWS::VPCLattice::TargetGroupConfig, "config"

    # The date and time that the target group was created, in ISO-8601
    # format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time that the target group was last updated, in ISO-8601
    # format.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The status.
    member status : (AWS::VPCLattice::TargetGroupStatus | ::String), "status", converter: AWS::VPCLattice::Converters::TargetGroupStatus

    # The Amazon Resource Names (ARNs) of the service.
    member service_arns : ::Array(::String), "serviceArns"

    # The failure message.
    member failure_message : ::String, "failureMessage"

    # The failure code.
    member failure_code : ::String, "failureCode"

    define_shape_methods
  end

  # Describes the constraints for a header match. Matches incoming requests
  # with rule based on request header value before applying rule action.
  class HeaderMatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the header.
    member name : ::String, "name", required: true

    # **Required.**
    # The header match type.
    member match : AWS::VPCLattice::HeaderMatchType::Type, "match", converter: AWS::VPCLattice::HeaderMatchType, required: true

    # Indicates whether the match is case sensitive.
    member case_sensitive : ::Bool, "caseSensitive"

    define_shape_methods
  end

  # Describes a header match type.
  module HeaderMatchType
    module Readers
      define_variant_readers(
        {as_exact, Variants::Exact, ::String},
        {as_prefix, Variants::Prefix, ::String},
        {as_contains, Variants::Contains, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An exact type match.
      class Exact
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_exact, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A prefix type match. Matches the value with the prefix.
      class Prefix
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_prefix, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A contains type match.
      class Contains
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_contains, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Exact | Variants::Prefix | Variants::Contains | Unknown

    define_variant_factories(
      {exact, Exact, ::String},
      {prefix, Prefix, ::String},
      {contains, Contains, ::String},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "exact"    then Variants::Exact.new(pull)
                 when "prefix"   then Variants::Prefix.new(pull)
                 when "contains" then Variants::Contains.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "HeaderMatchType",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "HeaderMatchType",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Exact    then "exact"
              in Variants::Prefix   then "prefix"
              in Variants::Contains then "contains"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VPCLattice::HeaderMatchType::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::VPCLattice::HeaderMatchType.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VPCLattice::HeaderMatchType.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VPCLattice::HeaderMatchType.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VPCLattice::HeaderMatchType.to_json(__v, json) } }
        end
      end
    end
  end

  # Describes the health check configuration of a target group. Health check
  # configurations aren't used for target groups of type `LAMBDA` or `ALB`.
  class HealthCheckConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether health checking is enabled.
    member enabled : ::Bool, "enabled"

    # The protocol used when performing health checks on targets. The
    # possible protocols are `HTTP` and `HTTPS`. The default is `HTTP`.
    member protocol : (AWS::VPCLattice::TargetGroupProtocol | ::String), "protocol", converter: AWS::VPCLattice::Converters::TargetGroupProtocol

    # The protocol version used when performing health checks on targets.
    # The possible protocol versions are `HTTP1` and `HTTP2`.
    member protocol_version : (AWS::VPCLattice::HealthCheckProtocolVersion | ::String), "protocolVersion", converter: AWS::VPCLattice::Converters::HealthCheckProtocolVersion

    # The port used when performing health checks on targets. The default
    # setting is the port that a target receives traffic on.
    member port : ::Int32, "port"

    # The destination for health checks on the targets. If the protocol
    # version is `HTTP/1.1` or `HTTP/2`, specify a valid URI (for example,
    # `/path?query`). The default path is `/`. Health checks are not
    # supported if the protocol version is `gRPC`, however, you can choose
    # `HTTP/1.1` or `HTTP/2` and specify a valid URI.
    member path : ::String, "path"

    # The approximate amount of time, in seconds, between health checks of
    # an individual target. The range is 5–300 seconds. The default is 30
    # seconds.
    member health_check_interval_seconds : ::Int32, "healthCheckIntervalSeconds"

    # The amount of time, in seconds, to wait before reporting a target as
    # unhealthy. The range is 1–120 seconds. The default is 5 seconds.
    member health_check_timeout_seconds : ::Int32, "healthCheckTimeoutSeconds"

    # The number of consecutive successful health checks required before
    # considering an unhealthy target healthy. The range is 2–10. The
    # default is 5.
    member healthy_threshold_count : ::Int32, "healthyThresholdCount"

    # The number of consecutive failed health checks required before
    # considering a target unhealthy. The range is 2–10. The default is 2.
    member unhealthy_threshold_count : ::Int32, "unhealthyThresholdCount"

    # The codes to use when checking for a successful response from a
    # target.
    member matcher : AWS::VPCLattice::Matcher::Type, "matcher", converter: AWS::VPCLattice::Matcher

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::HealthCheckProtocolVersion, HealthCheckProtocolVersion,
    {Http1, "HTTP1", "Indicates use of HTTP/1.1 to send requests to target"},
    {Http2, "HTTP2", "Indicates use of HTTP/2 to send requests to target"},
  )

  # Describes criteria that can be applied to incoming requests.
  class HttpMatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The HTTP method type.
    member method : ::String, "method"

    # The path match.
    member path_match : AWS::VPCLattice::PathMatch, "pathMatch"

    # The header matches. Matches incoming requests with rule based on
    # request header value before applying rule action.
    member header_matches : ::Array(AWS::VPCLattice::HeaderMatch), "headerMatches"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The number of seconds to wait before retrying.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # An unexpected error occurred while processing the request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::IpAddressType, IpAddressType,
    {Ipv4, "IPV4", "Indicates IPv4 address type"},
    {Ipv6, "IPV6", "Indicates IPv6 address type"},
  )

  # Describes an IP resource.
  class IpResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The IP address of the IP resource.
    member ip_address : ::String, "ipAddress"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::LambdaEventStructureVersion, LambdaEventStructureVersion,
    {V1, "V1", "This is the default lambda event structure version"},
    {V2, "V2", "Indicates use of lambda event structure version 2"},
  )

  class ListAccessLogSubscriptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the service network or service.
    member resource_identifier : ::String, "resourceIdentifier", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceIdentifier"}

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAccessLogSubscriptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the access log subscriptions.
    member items : ::Array(AWS::VPCLattice::AccessLogSubscriptionSummary), "items", required: true

    # A pagination token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDomainVerificationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDomainVerificationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the domain verifications.
    member items : ::Array(AWS::VPCLattice::DomainVerificationSummary), "items", required: true

    # A pagination token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListListenersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the service.
    member service_identifier : ::String, "serviceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceIdentifier"}

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListListenersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the listeners.
    member items : ::Array(AWS::VPCLattice::ListenerSummary), "items", required: true

    # If there are additional results, a pagination token for the next page
    # of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListResourceConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the resource gateway for the resource configuration.
    member resource_gateway_identifier : ::String, "resourceGatewayIdentifier", ignore_serialize: true, http: {location: :query, wire: "resourceGatewayIdentifier"}

    # The ID of the resource configuration of type `Group`.
    member resource_configuration_group_identifier : ::String, "resourceConfigurationGroupIdentifier", ignore_serialize: true, http: {location: :query, wire: "resourceConfigurationGroupIdentifier"}

    # The domain verification ID.
    member domain_verification_identifier : ::String, "domainVerificationIdentifier", ignore_serialize: true, http: {location: :query, wire: "domainVerificationIdentifier"}

    # The maximum page size.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListResourceConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the resource configurations.
    member items : ::Array(AWS::VPCLattice::ResourceConfigurationSummary), "items"

    # If there are additional results, a pagination token for the next page
    # of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListResourceEndpointAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID for the resource configuration associated with the VPC
    # endpoint.
    member resource_configuration_identifier : ::String, "resourceConfigurationIdentifier", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceConfigurationIdentifier"}

    # The ID of the association.
    member resource_endpoint_association_identifier : ::String, "resourceEndpointAssociationIdentifier", ignore_serialize: true, http: {location: :query, wire: "resourceEndpointAssociationIdentifier"}

    # The ID of the VPC endpoint in the association.
    member vpc_endpoint_id : ::String, "vpcEndpointId", ignore_serialize: true, http: {location: :query, wire: "vpcEndpointId"}

    # The owner of the VPC endpoint in the association.
    member vpc_endpoint_owner : ::String, "vpcEndpointOwner", ignore_serialize: true, http: {location: :query, wire: "vpcEndpointOwner"}

    # The maximum page size.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListResourceEndpointAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the VPC endpoint associations.
    member items : ::Array(AWS::VPCLattice::ResourceEndpointAssociationSummary), "items", required: true

    # If there are additional results, a pagination token for the next page
    # of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListResourceGatewaysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum page size.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If there are additional results, a pagination token for the next page
    # of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListResourceGatewaysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the resource gateways.
    member items : ::Array(AWS::VPCLattice::ResourceGatewaySummary), "items"

    # If there are additional results, a pagination token for the next page
    # of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the service.
    member service_identifier : ::String, "serviceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceIdentifier"}

    # **Required.**
    # The ID or ARN of the listener.
    member listener_identifier : ::String, "listenerIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "listenerIdentifier"}

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the rules.
    member items : ::Array(AWS::VPCLattice::RuleSummary), "items", required: true

    # If there are additional results, a pagination token for the next page
    # of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListServiceNetworkResourceAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the service network.
    member service_network_identifier : ::String, "serviceNetworkIdentifier", ignore_serialize: true, http: {location: :query, wire: "serviceNetworkIdentifier"}

    # The ID of the resource configuration.
    member resource_configuration_identifier : ::String, "resourceConfigurationIdentifier", ignore_serialize: true, http: {location: :query, wire: "resourceConfigurationIdentifier"}

    # The maximum page size.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If there are additional results, a pagination token for the next page
    # of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Include service network resource associations of the child resource
    # configuration with the grouped resource configuration.
    #
    # The type is boolean and the default value is false.
    member include_children : ::Bool, "includeChildren", ignore_serialize: true, http: {location: :query, wire: "includeChildren"}

    define_shape_methods
  end

  class ListServiceNetworkResourceAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the associations.
    member items : ::Array(AWS::VPCLattice::ServiceNetworkResourceAssociationSummary), "items", required: true

    # If there are additional results, a pagination token for the next page
    # of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListServiceNetworkServiceAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID or ARN of the service network.
    member service_network_identifier : ::String, "serviceNetworkIdentifier", ignore_serialize: true, http: {location: :query, wire: "serviceNetworkIdentifier"}

    # The ID or ARN of the service.
    member service_identifier : ::String, "serviceIdentifier", ignore_serialize: true, http: {location: :query, wire: "serviceIdentifier"}

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListServiceNetworkServiceAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the associations.
    member items : ::Array(AWS::VPCLattice::ServiceNetworkServiceAssociationSummary), "items", required: true

    # If there are additional results, a pagination token for the next page
    # of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListServiceNetworkVpcAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID or ARN of the service network.
    member service_network_identifier : ::String, "serviceNetworkIdentifier", ignore_serialize: true, http: {location: :query, wire: "serviceNetworkIdentifier"}

    # The ID or ARN of the VPC.
    member vpc_identifier : ::String, "vpcIdentifier", ignore_serialize: true, http: {location: :query, wire: "vpcIdentifier"}

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListServiceNetworkVpcAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the associations.
    member items : ::Array(AWS::VPCLattice::ServiceNetworkVpcAssociationSummary), "items", required: true

    # If there are additional results, a pagination token for the next page
    # of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListServiceNetworkVpcEndpointAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the service network associated with the VPC endpoint.
    member service_network_identifier : ::String, "serviceNetworkIdentifier", ignore_serialize: true, required: true, http: {location: :query, wire: "serviceNetworkIdentifier"}

    # The maximum page size.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If there are additional results, a pagination token for the next page
    # of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListServiceNetworkVpcEndpointAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the association between the VPC endpoint and service
    # network.
    member items : ::Array(AWS::VPCLattice::ServiceNetworkEndpointAssociation), "items", required: true

    # If there are additional results, a pagination token for the next page
    # of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListServiceNetworksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListServiceNetworksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the service networks.
    member items : ::Array(AWS::VPCLattice::ServiceNetworkSummary), "items", required: true

    # If there are additional results, a pagination token for the next page
    # of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListServicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListServicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the services.
    member items : ::Array(AWS::VPCLattice::ServiceSummary), "items"

    # If there are additional results, a pagination token for the next page
    # of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the tags.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListTargetGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The ID or ARN of the VPC.
    member vpc_identifier : ::String, "vpcIdentifier", ignore_serialize: true, http: {location: :query, wire: "vpcIdentifier"}

    # The target group type.
    member target_group_type : (AWS::VPCLattice::TargetGroupType | ::String), "targetGroupType", converter: AWS::VPCLattice::Converters::TargetGroupType, ignore_serialize: true, http: {location: :query, wire: "targetGroupType"}

    define_shape_methods
  end

  class ListTargetGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the target groups.
    member items : ::Array(AWS::VPCLattice::TargetGroupSummary), "items"

    # If there are additional results, a pagination token for the next page
    # of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTargetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the target group.
    member target_group_identifier : ::String, "targetGroupIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "targetGroupIdentifier"}

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The targets.
    member targets : ::Array(AWS::VPCLattice::Target), "targets"

    define_shape_methods
  end

  class ListTargetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the targets.
    member items : ::Array(AWS::VPCLattice::TargetSummary), "items", required: true

    # If there are additional results, a pagination token for the next page
    # of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::ListenerProtocol, ListenerProtocol,
    {Http, "HTTP", "Indicates HTTP protocol"},
    {Https, "HTTPS", "Indicates HTTPS protocol"},
    {TlsPassthrough, "TLS_PASSTHROUGH", "Indicates TLS_PASSTHROUGH protocol"},
  )

  # Summary information about a listener.
  class ListenerSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the listener.
    member arn : ::String, "arn"

    # The ID of the listener.
    member id : ::String, "id"

    # The name of the listener.
    member name : ::String, "name"

    # The listener protocol.
    member protocol : (AWS::VPCLattice::ListenerProtocol | ::String), "protocol", converter: AWS::VPCLattice::Converters::ListenerProtocol

    # The listener port.
    member port : ::Int32, "port"

    # The date and time that the listener was created, in ISO-8601 format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time that the listener was last updated, in ISO-8601
    # format.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Describes the codes to use when checking for a successful response from a
  # target for health checks.
  module Matcher
    module Readers
      define_variant_readers(
        {as_http_code, Variants::HttpCode, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The HTTP code to use when checking for a successful response from a
      # target.
      class HttpCode
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_http_code, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::HttpCode | Unknown

    define_variant_factories(
      {http_code, HttpCode, ::String},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "httpCode" then Variants::HttpCode.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Matcher",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Matcher",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::HttpCode then "httpCode"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VPCLattice::Matcher::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::VPCLattice::Matcher.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VPCLattice::Matcher.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VPCLattice::Matcher.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VPCLattice::Matcher.to_json(__v, json) } }
        end
      end
    end
  end

  # Describes the conditions that can be applied when matching a path for
  # incoming requests.
  class PathMatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of path match.
    member match : AWS::VPCLattice::PathMatchType::Type, "match", converter: AWS::VPCLattice::PathMatchType, required: true

    # Specifies whether the match is case sensitive. Defaults to `true`
    # (case-sensitive matching). Set to `false` to match the path
    # case-insensitively.
    member case_sensitive : ::Bool, "caseSensitive"

    define_shape_methods
  end

  # Describes a path match type. Each rule can include only one of the
  # following types of paths.
  module PathMatchType
    module Readers
      define_variant_readers(
        {as_exact, Variants::Exact, ::String},
        {as_prefix, Variants::Prefix, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An exact match of the path.
      class Exact
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_exact, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A prefix match of the path.
      class Prefix
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_prefix, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Exact | Variants::Prefix | Unknown

    define_variant_factories(
      {exact, Exact, ::String},
      {prefix, Prefix, ::String},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "exact"  then Variants::Exact.new(pull)
                 when "prefix" then Variants::Prefix.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PathMatchType",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PathMatchType",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Exact  then "exact"
              in Variants::Prefix then "prefix"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VPCLattice::PathMatchType::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::VPCLattice::PathMatchType.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VPCLattice::PathMatchType.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VPCLattice::PathMatchType.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VPCLattice::PathMatchType.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies which account pays for a category of charges on a VPC endpoint
  # association.
  class PayerResponsibilityEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The category of charges that this entry applies to.
    # `ResourceGatewayCharges` covers the resource gateway's data processing
    # charge.
    member scope : (AWS::VPCLattice::PayerResponsibilityScope | ::String), "scope", converter: AWS::VPCLattice::Converters::PayerResponsibilityScope

    # The account that pays this category of charges. `VpcEndpointAccount`
    # owns the VPC endpoint. `ResourceGatewayAccount` owns the resource
    # gateway.
    member payer_responsibility_type : (AWS::VPCLattice::PayerResponsibilityPayer | ::String), "payerResponsibilityType", converter: AWS::VPCLattice::Converters::PayerResponsibilityPayer

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::PayerResponsibilityPayer, PayerResponsibilityPayer,
    {VpcEndpointAccount, "VpcEndpointAccount", "The VPC endpoint account pays"},
    {ResourceGatewayAccount, "ResourceGatewayAccount", "The resource gateway account pays"},
  )

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::PayerResponsibilityScope, PayerResponsibilityScope,
    {ResourceGatewayCharges, "ResourceGatewayCharges", "Charges for the resource gateway"},
  )

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::PrivateDnsPreference, PrivateDnsPreference,
    {VerifiedDomainsOnly, "VERIFIED_DOMAINS_ONLY", ""},
    {AllDomains, "ALL_DOMAINS", ""},
    {VerifiedDomainsAndSpecifiedDomains, "VERIFIED_DOMAINS_AND_SPECIFIED_DOMAINS", ""},
    {SpecifiedDomainsOnly, "SPECIFIED_DOMAINS_ONLY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::ProtocolType, ProtocolType,
    {Tcp, "TCP", "Resource Configuration protocol type TCP"},
    {TcpUdp, "TCP_UDP", "Resource Configuration protocol type TCP_UDP"},
  )

  class PutAuthPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the service network or service for which the policy
    # is created.
    member resource_identifier : ::String, "resourceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceIdentifier"}

    # **Required.**
    # The auth policy. The policy string in JSON must not contain newlines
    # or blank lines.
    member policy : ::String, "policy", required: true

    define_shape_methods
  end

  class PutAuthPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The auth policy. The policy string in JSON must not contain newlines
    # or blank lines.
    member policy : ::String, "policy"

    # The state of the auth policy. The auth policy is only active when the
    # auth type is set to `AWS_IAM`. If you provide a policy, then
    # authentication and authorization decisions are made based on this
    # policy and the client's IAM policy. If the Auth type is `NONE`, then,
    # any auth policy that you provide remains inactive. For more
    # information, see [Create a service
    # network](https://docs.aws.amazon.com/vpc-lattice/latest/ug/service-networks.html#create-service-network)
    # in the *Amazon VPC Lattice User Guide*.
    member state : (AWS::VPCLattice::AuthPolicyState | ::String), "state", converter: AWS::VPCLattice::Converters::AuthPolicyState

    define_shape_methods
  end

  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the service network or service for which the policy
    # is created.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # An IAM policy. The policy string in JSON must not contain newlines or
    # blank lines.
    member policy : ::String, "policy", required: true

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class RegisterTargetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the target group.
    member target_group_identifier : ::String, "targetGroupIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "targetGroupIdentifier"}

    # **Required.**
    # The targets.
    member targets : ::Array(AWS::VPCLattice::Target), "targets", required: true

    define_shape_methods
  end

  class RegisterTargetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The targets that were successfully registered.
    member successful : ::Array(AWS::VPCLattice::Target), "successful"

    # The targets that were not registered.
    member unsuccessful : ::Array(AWS::VPCLattice::TargetFailure), "unsuccessful"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::ResourceConfigDnsResolution, ResourceConfigDnsResolution,
    {InVpc, "IN_VPC", "Enable private DNS resolution within VPC for resources behind this\nresource gateway"},
    {Public, "PUBLIC", "Use public DNS resolution for resources behind this resource gateway"},
  )

  # Describes a resource configuration.
  module ResourceConfigurationDefinition
    module Readers
      define_variant_readers(
        {as_dns_resource, Variants::DnsResource, AWS::VPCLattice::DnsResource},
        {as_ip_resource, Variants::IpResource, AWS::VPCLattice::IpResource},
        {as_arn_resource, Variants::ArnResource, AWS::VPCLattice::ArnResource},
        {as_cidr_resource, Variants::CidrResource, AWS::VPCLattice::CidrResource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The DNS name of the resource.
      class DnsResource
        getter value : AWS::VPCLattice::DnsResource

        def initialize(@value : AWS::VPCLattice::DnsResource)
        end

        include Readers
        override_variant_reader(as_dns_resource, AWS::VPCLattice::DnsResource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VPCLattice::DnsResource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The IP resource.
      class IpResource
        getter value : AWS::VPCLattice::IpResource

        def initialize(@value : AWS::VPCLattice::IpResource)
        end

        include Readers
        override_variant_reader(as_ip_resource, AWS::VPCLattice::IpResource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VPCLattice::IpResource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Amazon Resource Name (ARN) of the resource.
      class ArnResource
        getter value : AWS::VPCLattice::ArnResource

        def initialize(@value : AWS::VPCLattice::ArnResource)
        end

        include Readers
        override_variant_reader(as_arn_resource, AWS::VPCLattice::ArnResource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VPCLattice::ArnResource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The network segment for a resource configuration of type CIDR,
      # specified as one or more CIDR ranges (`cidrRanges`). Resources whose
      # IP addresses fall within these ranges are reachable through a `Tunnel`
      # VPC endpoint.
      class CidrResource
        getter value : AWS::VPCLattice::CidrResource

        def initialize(@value : AWS::VPCLattice::CidrResource)
        end

        include Readers
        override_variant_reader(as_cidr_resource, AWS::VPCLattice::CidrResource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VPCLattice::CidrResource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DnsResource | Variants::IpResource | Variants::ArnResource | Variants::CidrResource | Unknown

    define_variant_factories(
      {dns_resource, DnsResource, AWS::VPCLattice::DnsResource},
      {ip_resource, IpResource, AWS::VPCLattice::IpResource},
      {arn_resource, ArnResource, AWS::VPCLattice::ArnResource},
      {cidr_resource, CidrResource, AWS::VPCLattice::CidrResource},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "dnsResource"  then Variants::DnsResource.new(pull)
                 when "ipResource"   then Variants::IpResource.new(pull)
                 when "arnResource"  then Variants::ArnResource.new(pull)
                 when "cidrResource" then Variants::CidrResource.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ResourceConfigurationDefinition",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ResourceConfigurationDefinition",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::DnsResource  then "dnsResource"
              in Variants::IpResource   then "ipResource"
              in Variants::ArnResource  then "arnResource"
              in Variants::CidrResource then "cidrResource"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VPCLattice::ResourceConfigurationDefinition::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::VPCLattice::ResourceConfigurationDefinition.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VPCLattice::ResourceConfigurationDefinition.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VPCLattice::ResourceConfigurationDefinition.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VPCLattice::ResourceConfigurationDefinition.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::ResourceConfigurationIpAddressType, ResourceConfigurationIpAddressType,
    {Ipv4, "IPV4", "Ipv4 ip address type for dns type resource configs"},
    {Ipv6, "IPV6", "IPv6 ip address type for dns type resource configs"},
    {Dualstack, "DUALSTACK", "Dualstack ip address type for dns type resource configs"},
  )

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::ResourceConfigurationStatus, ResourceConfigurationStatus,
    {Active, "ACTIVE", "Resource Configuration is active."},
    {CreateInProgress, "CREATE_IN_PROGRESS", "Resource Configuration creation in progress."},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", "Resource Configuration update in progress."},
    {DeleteInProgress, "DELETE_IN_PROGRESS", "Resource Configuration deletion in progress"},
    {CreateFailed, "CREATE_FAILED", "Resource Configuration creation failed"},
    {UpdateFailed, "UPDATE_FAILED", "Resource Configuration update failed"},
    {DeleteFailed, "DELETE_FAILED", "Resource Configuration deletion failed."},
  )

  # Summary information about a resource configuration.
  class ResourceConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the resource configuration.
    member id : ::String, "id"

    # The name of the resource configuration.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the resource configuration.
    member arn : ::String, "arn"

    # The ID of the resource gateway.
    member resource_gateway_id : ::String, "resourceGatewayId"

    # The ID of the group resource configuration.
    member resource_configuration_group_id : ::String, "resourceConfigurationGroupId"

    # The type of resource configuration.
    #
    # - `SINGLE` - A single resource.
    # - `GROUP` - A group of resources. You must create a group resource
    #   configuration before you create a child resource configuration.
    # - `CHILD` - A single resource that is part of a group resource
    #   configuration.
    # - `ARN` - An Amazon Web Services resource.
    # - `CIDR` - A network segment (a range of IP addresses) accessed
    #   through a `Tunnel` VPC endpoint.
    member type_ : (AWS::VPCLattice::ResourceConfigurationType | ::String), "type", converter: AWS::VPCLattice::Converters::ResourceConfigurationType

    # The status of the resource configuration.
    member status : (AWS::VPCLattice::ResourceConfigurationStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ResourceConfigurationStatus

    # Indicates whether the resource configuration was created and is
    # managed by Amazon.
    member amazon_managed : ::Bool, "amazonManaged"

    # The date and time that the resource configuration was created, in
    # ISO-8601 format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The most recent date and time that the resource configuration was
    # updated, in ISO-8601 format.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The custom domain name.
    member custom_domain_name : ::String, "customDomainName"

    # The domain verification ID.
    member domain_verification_id : ::String, "domainVerificationId"

    # (GROUP) The group domain for a group resource configuration. Any
    # domains that you create for the child resource are subdomains of the
    # group domain. Child resources inherit the verification status of the
    # domain.
    member group_domain : ::String, "groupDomain"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::ResourceConfigurationType, ResourceConfigurationType,
    {Group, "GROUP", "Resource Configuration of type GROUP"},
    {Child, "CHILD", "Resource Configuration of type CHILD"},
    {Single, "SINGLE", "Resource Configuration of type SINGLE"},
    {Arn, "ARN", "Resource Configuration of type ARN"},
    {Cidr, "CIDR", "Resource Configuration of type CIDR"},
  )

  # Summary information about a VPC endpoint association.
  class ResourceEndpointAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the VPC endpoint association.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the VPC endpoint association.
    member arn : ::String, "arn"

    # The ID of the resource configuration.
    member resource_configuration_id : ::String, "resourceConfigurationId"

    # The Amazon Resource Name (ARN) of the resource configuration.
    member resource_configuration_arn : ::String, "resourceConfigurationArn"

    # The name of the resource configuration.
    member resource_configuration_name : ::String, "resourceConfigurationName"

    # The ID of the VPC endpoint.
    member vpc_endpoint_id : ::String, "vpcEndpointId"

    # The owner of the VPC endpoint.
    member vpc_endpoint_owner : ::String, "vpcEndpointOwner"

    # The account that created the association.
    member created_by : ::String, "createdBy"

    # The date and time that the VPC endpoint association was created, in
    # ISO-8601 format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # Who pays for each category of charges on the VPC endpoint association.
    member payer_responsibility : ::Array(AWS::VPCLattice::PayerResponsibilityEntry), "payerResponsibility"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::ResourceGatewayIpAddressType, ResourceGatewayIpAddressType,
    {Ipv4, "IPV4", "Ipv4 ip address type for resource gateway"},
    {Ipv6, "IPV6", "IPv6 ip address type for resource gateway"},
    {Dualstack, "DUALSTACK", "Dualstack ip address type for resource gateway"},
  )

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::ResourceGatewayStatus, ResourceGatewayStatus,
    {Active, "ACTIVE", "Resource Gateway is active."},
    {CreateInProgress, "CREATE_IN_PROGRESS", "Resource Gateway creation in progress."},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", "Resource Gateway update in progress."},
    {DeleteInProgress, "DELETE_IN_PROGRESS", "Resource Gateway deletion in progress"},
    {CreateFailed, "CREATE_FAILED", "Resource Gateway creation failed"},
    {UpdateFailed, "UPDATE_FAILED", "Reosurce Gateway update failed"},
    {DeleteFailed, "DELETE_FAILED", "Resource Gateway deletion failed."},
  )

  # Summary information about a resource gateway.
  class ResourceGatewaySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the resource gateway.
    member name : ::String, "name"

    # The ID of the resource gateway.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the resource gateway.
    member arn : ::String, "arn"

    # The name of the resource gateway.
    member status : (AWS::VPCLattice::ResourceGatewayStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ResourceGatewayStatus

    # The ID of the VPC for the resource gateway.
    member vpc_identifier : ::String, "vpcIdentifier"

    # The IDs of the VPC subnets for the resource gateway.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The IDs of the security groups applied to the resource gateway.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The type of IP address used by the resource gateway.
    member ip_address_type : (AWS::VPCLattice::ResourceGatewayIpAddressType | ::String), "ipAddressType", converter: AWS::VPCLattice::Converters::ResourceGatewayIpAddressType

    # The number of IPv4 addresses in each ENI for the resource gateway.
    member ipv4_addresses_per_eni : ::Int32, "ipv4AddressesPerEni"

    # The DNS resolution type for resource configurations that are
    # associated with this resource gateway.
    member resource_config_dns_resolution : (AWS::VPCLattice::ResourceConfigDnsResolution | ::String), "resourceConfigDnsResolution", converter: AWS::VPCLattice::Converters::ResourceConfigDnsResolution

    # The date and time that the VPC endpoint association was created, in
    # ISO-8601 format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The most recent date and time that the resource gateway was updated,
    # in ISO-8601 format.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The resource ID.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The resource type.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request references a resource that does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Describes the action for a rule.
  module RuleAction
    module Readers
      define_variant_readers(
        {as_forward, Variants::Forward, AWS::VPCLattice::ForwardAction},
        {as_fixed_response, Variants::FixedResponse, AWS::VPCLattice::FixedResponseAction},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The forward action. Traffic that matches the rule is forwarded to the
      # specified target groups.
      class Forward
        getter value : AWS::VPCLattice::ForwardAction

        def initialize(@value : AWS::VPCLattice::ForwardAction)
        end

        include Readers
        override_variant_reader(as_forward, AWS::VPCLattice::ForwardAction)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VPCLattice::ForwardAction.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The fixed response action. The rule returns a custom HTTP response.
      class FixedResponse
        getter value : AWS::VPCLattice::FixedResponseAction

        def initialize(@value : AWS::VPCLattice::FixedResponseAction)
        end

        include Readers
        override_variant_reader(as_fixed_response, AWS::VPCLattice::FixedResponseAction)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VPCLattice::FixedResponseAction.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Forward | Variants::FixedResponse | Unknown

    define_variant_factories(
      {forward, Forward, AWS::VPCLattice::ForwardAction},
      {fixed_response, FixedResponse, AWS::VPCLattice::FixedResponseAction},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "forward"       then Variants::Forward.new(pull)
                 when "fixedResponse" then Variants::FixedResponse.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RuleAction",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RuleAction",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Forward       then "forward"
              in Variants::FixedResponse then "fixedResponse"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VPCLattice::RuleAction::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::VPCLattice::RuleAction.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VPCLattice::RuleAction.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VPCLattice::RuleAction.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VPCLattice::RuleAction.to_json(__v, json) } }
        end
      end
    end
  end

  # Describes a rule match.
  module RuleMatch
    module Readers
      define_variant_readers(
        {as_http_match, Variants::HttpMatch, AWS::VPCLattice::HttpMatch},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The HTTP criteria that a rule must match.
      class HttpMatch
        getter value : AWS::VPCLattice::HttpMatch

        def initialize(@value : AWS::VPCLattice::HttpMatch)
        end

        include Readers
        override_variant_reader(as_http_match, AWS::VPCLattice::HttpMatch)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VPCLattice::HttpMatch.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::HttpMatch | Unknown

    define_variant_factories(
      {http_match, HttpMatch, AWS::VPCLattice::HttpMatch},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "httpMatch" then Variants::HttpMatch.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RuleMatch",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RuleMatch",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::HttpMatch then "httpMatch"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VPCLattice::RuleMatch::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::VPCLattice::RuleMatch.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VPCLattice::RuleMatch.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VPCLattice::RuleMatch.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VPCLattice::RuleMatch.to_json(__v, json) } }
        end
      end
    end
  end

  # Summary information about a listener rule.
  class RuleSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the rule.
    member arn : ::String, "arn"

    # The ID of the rule.
    member id : ::String, "id"

    # The name of the rule.
    member name : ::String, "name"

    # Indicates whether this is the default listener rule.
    member is_default : ::Bool, "isDefault"

    # The priority of the rule.
    member priority : ::Int32, "priority"

    # The date and time that the listener rule was created, in ISO-8601
    # format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time that the listener rule was last updated, in ISO-8601
    # format.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Describes a rule update.
  class RuleUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the rule.
    member rule_identifier : ::String, "ruleIdentifier", required: true

    # The rule match.
    member match : AWS::VPCLattice::RuleMatch::Type, "match", converter: AWS::VPCLattice::RuleMatch

    # The rule priority. A listener can't have multiple rules with the same
    # priority.
    member priority : ::Int32, "priority"

    # The rule action.
    member action : AWS::VPCLattice::RuleAction::Type, "action", converter: AWS::VPCLattice::RuleAction

    define_shape_methods
  end

  # Describes a rule update that failed.
  class RuleUpdateFailure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID or ARN of the rule.
    member rule_identifier : ::String, "ruleIdentifier"

    # The failure code.
    member failure_code : ::String, "failureCode"

    # The failure message.
    member failure_message : ::String, "failureMessage"

    define_shape_methods
  end

  # Describes a successful rule update.
  class RuleUpdateSuccess
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the listener.
    member arn : ::String, "arn"

    # The ID of the listener.
    member id : ::String, "id"

    # The name of the listener.
    member name : ::String, "name"

    # Indicates whether this is the default rule.
    member is_default : ::Bool, "isDefault"

    # The rule match.
    member match : AWS::VPCLattice::RuleMatch::Type, "match", converter: AWS::VPCLattice::RuleMatch

    # The rule priority.
    member priority : ::Int32, "priority"

    # The action for the rule.
    member action : AWS::VPCLattice::RuleAction::Type, "action", converter: AWS::VPCLattice::RuleAction

    define_shape_methods
  end

  # Describes the association between a service network and a VPC endpoint.
  class ServiceNetworkEndpointAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the VPC endpoint associated with the service network.
    member vpc_endpoint_id : ::String, "vpcEndpointId"

    # The ID of the VPC for the association.
    member vpc_id : ::String, "vpcId"

    # The owner of the VPC endpoint associated with the service network.
    member vpc_endpoint_owner_id : ::String, "vpcEndpointOwnerId"

    # The ID of the association.
    member id : ::String, "id"

    # The state of the association.
    member state : ::String, "state"

    # The Amazon Resource Name (ARN) of the service network.
    member service_network_arn : ::String, "serviceNetworkArn"

    # The date and time that the association was created, in ISO-8601
    # format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::ServiceNetworkLogType, ServiceNetworkLogType,
    {Service, "SERVICE", "Indicates logs for Lattice services."},
    {Resource, "RESOURCE", "Indicates logs for Lattice resource configurations."},
  )

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::ServiceNetworkResourceAssociationStatus, ServiceNetworkResourceAssociationStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", "ServiceNetwork and Resource association creation in progress"},
    {Active, "ACTIVE", "ServiceNetwork and Resource association is active"},
    {Partial, "PARTIAL", "ServiceNetwork and Resource association is partial"},
    {DeleteInProgress, "DELETE_IN_PROGRESS", "ServiceNetwork and Resource association deletion in progress"},
    {CreateFailed, "CREATE_FAILED", "ServiceNetwork and Resource association creation failed."},
    {DeleteFailed, "DELETE_FAILED", "ServiceNetwork and Resource association deletion failed"},
  )

  # Summary information about an association between a service network and a
  # resource configuration.
  class ServiceNetworkResourceAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the association between the service network and resource
    # configuration.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the association.
    member arn : ::String, "arn"

    # The status of the service network’s association with the resource
    # configuration. If the deletion fails, try to delete again.
    member status : (AWS::VPCLattice::ServiceNetworkResourceAssociationStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ServiceNetworkResourceAssociationStatus

    # The account that created the association.
    member created_by : ::String, "createdBy"

    # The date and time that the association was created, in ISO-8601
    # format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The ID of the resource configuration associated with the service
    # network.
    member resource_configuration_id : ::String, "resourceConfigurationId"

    # The Amazon Resource Name (ARN) of the association.
    member resource_configuration_arn : ::String, "resourceConfigurationArn"

    # The name of the resource configuration associated with the service
    # network.
    member resource_configuration_name : ::String, "resourceConfigurationName"

    # The ID of the service network associated with the resource
    # configuration.
    member service_network_id : ::String, "serviceNetworkId"

    # The Amazon Resource Name (ARN) of the service network associated with
    # the resource configuration.
    member service_network_arn : ::String, "serviceNetworkArn"

    # The name of the service network associated with the resource
    # configuration.
    member service_network_name : ::String, "serviceNetworkName"

    # The DNS entry for the service.
    member dns_entry : AWS::VPCLattice::DnsEntry, "dnsEntry"

    # The private DNS entry for the service. This entry includes only the
    # domain name.
    member private_dns_entry : AWS::VPCLattice::DnsEntry, "privateDnsEntry"

    # Specifies whether the association is managed by Amazon.
    member is_managed_association : ::Bool, "isManagedAssociation"

    # The failure code.
    member failure_code : ::String, "failureCode"

    # Indicates if private DNS is enabled for the service network resource
    # association.
    member private_dns_enabled : ::Bool, "privateDnsEnabled"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::ServiceNetworkServiceAssociationStatus, ServiceNetworkServiceAssociationStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", "ServiceNetwork and Service association creation in progress"},
    {Active, "ACTIVE", "ServiceNetwork and Service association is active"},
    {DeleteInProgress, "DELETE_IN_PROGRESS", "ServiceNetwork and Service association deletion in progress"},
    {CreateFailed, "CREATE_FAILED", "ServiceNetwork and Service association creation failed."},
    {DeleteFailed, "DELETE_FAILED", "ServiceNetwork and Service association deletion failed"},
  )

  # Summary information about an association between a service network and a
  # service.
  class ServiceNetworkServiceAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the association.
    member id : ::String, "id"

    # The status of the service network’s association with the service. If
    # the deletion fails, try to delete again.
    member status : (AWS::VPCLattice::ServiceNetworkServiceAssociationStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ServiceNetworkServiceAssociationStatus

    # The Amazon Resource Name (ARN) of the association.
    member arn : ::String, "arn"

    # The account that created the association.
    member created_by : ::String, "createdBy"

    # The date and time that the association was created, in ISO-8601
    # format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The ID of the service.
    member service_id : ::String, "serviceId"

    # The name of the service.
    member service_name : ::String, "serviceName"

    # The Amazon Resource Name (ARN) of the service.
    member service_arn : ::String, "serviceArn"

    # The ID of the service network.
    member service_network_id : ::String, "serviceNetworkId"

    # The name of the service network.
    member service_network_name : ::String, "serviceNetworkName"

    # The Amazon Resource Name (ARN) of the service network.
    member service_network_arn : ::String, "serviceNetworkArn"

    # The DNS information.
    member dns_entry : AWS::VPCLattice::DnsEntry, "dnsEntry"

    # The custom domain name of the service.
    member custom_domain_name : ::String, "customDomainName"

    define_shape_methods
  end

  # Summary information about a service network.
  class ServiceNetworkSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the service network.
    member id : ::String, "id"

    # The name of the service network.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the service network.
    member arn : ::String, "arn"

    # The date and time that the service network was created, in ISO-8601
    # format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time that the service network was last updated, in
    # ISO-8601 format.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The number of VPCs associated with the service network.
    member number_of_associated_vp_cs : ::Int64, "numberOfAssociatedVPCs"

    # The number of services associated with the service network.
    member number_of_associated_services : ::Int64, "numberOfAssociatedServices"

    # The number of resource configurations associated with a service
    # network.
    member number_of_associated_resource_configurations : ::Int64, "numberOfAssociatedResourceConfigurations"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::ServiceNetworkVpcAssociationStatus, ServiceNetworkVpcAssociationStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", "ServiceNetwork and Vpc association creation in progress"},
    {Active, "ACTIVE", "ServiceNetwork and Vpc association is active"},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", "ServiceNetwork and Vpc association update in progress"},
    {DeleteInProgress, "DELETE_IN_PROGRESS", "ServiceNetwork and Vpc association deletion in progress"},
    {CreateFailed, "CREATE_FAILED", "ServiceNetwork and Vpc association creation failed."},
    {DeleteFailed, "DELETE_FAILED", "ServiceNetwork and Vpc association deletion failed"},
    {UpdateFailed, "UPDATE_FAILED", "ServiceNetwork and Vpc association update failed"},
  )

  # Summary information about an association between a service network and a
  # VPC.
  class ServiceNetworkVpcAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the association.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the association.
    member arn : ::String, "arn"

    # The status.
    member status : (AWS::VPCLattice::ServiceNetworkVpcAssociationStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ServiceNetworkVpcAssociationStatus

    # The account that created the association.
    member created_by : ::String, "createdBy"

    # The date and time that the association was created, in ISO-8601
    # format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The ID of the service network.
    member service_network_id : ::String, "serviceNetworkId"

    # The name of the service network.
    member service_network_name : ::String, "serviceNetworkName"

    # The Amazon Resource Name (ARN) of the service network.
    member service_network_arn : ::String, "serviceNetworkArn"

    # Indicates if private DNS is enabled for the service network VPC
    # association.
    member private_dns_enabled : ::Bool, "privateDnsEnabled"

    # The DNS options for the service network VPC association.
    member dns_options : AWS::VPCLattice::DnsOptions, "dnsOptions"

    # The ID of the VPC.
    member vpc_id : ::String, "vpcId"

    # The date and time that the association was last updated, in ISO-8601
    # format.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The resource type.
    member resource_type : ::String, "resourceType"

    # **Required.**
    # The service code.
    member service_code : ::String, "serviceCode"

    # **Required.**
    # The ID of the service quota that was exceeded.
    member quota_code : ::String, "quotaCode"

    # The resource ID.
    member resource_id : ::String, "resourceId"

    define_shape_methods
  end

  # The request would cause a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::ServiceStatus, ServiceStatus,
    {Active, "ACTIVE", "Service is active."},
    {CreateInProgress, "CREATE_IN_PROGRESS", "Service creation in progress."},
    {DeleteInProgress, "DELETE_IN_PROGRESS", "Service deletion in progress"},
    {CreateFailed, "CREATE_FAILED", "Service creation failed"},
    {DeleteFailed, "DELETE_FAILED", "Service deletion failed."},
  )

  # Summary information about a service.
  class ServiceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the service.
    member id : ::String, "id"

    # The name of the service.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the service.
    member arn : ::String, "arn"

    # The date and time that the service was created, in ISO-8601 format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time that the service was last updated, in ISO-8601
    # format.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The DNS information.
    member dns_entry : AWS::VPCLattice::DnsEntry, "dnsEntry"

    # The custom domain name of the service.
    member custom_domain_name : ::String, "customDomainName"

    # The status.
    member status : (AWS::VPCLattice::ServiceStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ServiceStatus

    define_shape_methods
  end

  # Specifies if the service network should be enabled for sharing.
  class SharingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies if the service network is enabled for sharing.
    member enabled : ::Bool, "enabled"

    define_shape_methods
  end

  class StartDomainVerificationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry a request that completed
    # successfully using the same client token and parameters, the retry
    # succeeds without performing any actions. If the parameters aren't
    # identical, the retry fails.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The domain name to verify ownership for.
    member domain_name : ::String, "domainName", required: true

    # The tags for the domain verification.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartDomainVerificationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the domain verification.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the domain verification.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The domain name being verified.
    member domain_name : ::String, "domainName", required: true

    # **Required.**
    # The current status of the domain verification process.
    member status : (AWS::VPCLattice::VerificationStatus | ::String), "status", converter: AWS::VPCLattice::Converters::VerificationStatus, required: true

    # The TXT record configuration used for domain verification.
    member txt_method_config : AWS::VPCLattice::TxtMethodConfig, "txtMethodConfig"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags for the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Describes a target.
  class Target
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the target. If the target group type is `INSTANCE`, this is
    # an instance ID. If the target group type is `IP`, this is an IP
    # address. If the target group type is `LAMBDA`, this is the ARN of a
    # Lambda function. If the target group type is `ALB`, this is the ARN of
    # an Application Load Balancer.
    member id : ::String, "id", required: true

    # The port on which the target is listening. For HTTP, the default is
    # 80. For HTTPS, the default is 443.
    member port : ::Int32, "port"

    define_shape_methods
  end

  # Describes a target failure.
  class TargetFailure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the target. If the target group type is `INSTANCE`, this is
    # an instance ID. If the target group type is `IP`, this is an IP
    # address. If the target group type is `LAMBDA`, this is the ARN of a
    # Lambda function. If the target group type is `ALB`, this is the ARN of
    # an Application Load Balancer.
    member id : ::String, "id"

    # The port on which the target is listening. This parameter doesn't
    # apply if the target is a Lambda function.
    member port : ::Int32, "port"

    # The failure code.
    member failure_code : ::String, "failureCode"

    # The failure message.
    member failure_message : ::String, "failureMessage"

    define_shape_methods
  end

  # Describes the configuration of a target group.
  #
  # For more information, see [Target
  # groups](https://docs.aws.amazon.com/vpc-lattice/latest/ug/target-groups.html)
  # in the *Amazon VPC Lattice User Guide*.
  class TargetGroupConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The port on which the targets are listening. For HTTP, the default is
    # 80. For HTTPS, the default is 443. Not supported if the target group
    # type is `LAMBDA`.
    member port : ::Int32, "port"

    # The protocol to use for routing traffic to the targets. The default is
    # the protocol of the target group. Not supported if the target group
    # type is `LAMBDA`.
    member protocol : (AWS::VPCLattice::TargetGroupProtocol | ::String), "protocol", converter: AWS::VPCLattice::Converters::TargetGroupProtocol

    # The protocol version. The default is `HTTP1`. Not supported if the
    # target group type is `LAMBDA`.
    member protocol_version : (AWS::VPCLattice::TargetGroupProtocolVersion | ::String), "protocolVersion", converter: AWS::VPCLattice::Converters::TargetGroupProtocolVersion

    # The type of IP address used for the target group. Supported only if
    # the target group type is `IP`. The default is `IPV4`.
    member ip_address_type : (AWS::VPCLattice::IpAddressType | ::String), "ipAddressType", converter: AWS::VPCLattice::Converters::IpAddressType

    # The ID of the VPC. Not supported if the target group type is `LAMBDA`.
    member vpc_identifier : ::String, "vpcIdentifier"

    # The health check configuration. Not supported if the target group type
    # is `LAMBDA` or `ALB`.
    member health_check : AWS::VPCLattice::HealthCheckConfig, "healthCheck"

    # The version of the event structure that your Lambda function receives.
    # Supported only if the target group type is `LAMBDA`. The default is
    # `V1`.
    member lambda_event_structure_version : (AWS::VPCLattice::LambdaEventStructureVersion | ::String), "lambdaEventStructureVersion", converter: AWS::VPCLattice::Converters::LambdaEventStructureVersion

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::TargetGroupProtocol, TargetGroupProtocol,
    {Http, "HTTP", "Indicates HTTP protocol"},
    {Https, "HTTPS", "Indicates HTTPS protocol"},
    {Tcp, "TCP", "Indicates TCP protocol"},
  )

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::TargetGroupProtocolVersion, TargetGroupProtocolVersion,
    {Http1, "HTTP1", "Indicates use of HTTP/1.1 to send requests to target"},
    {Http2, "HTTP2", "Indicates use of HTTP/2 to send requests to target"},
    {Grpc, "GRPC", "Indicates use of gRPC to send requests to target"},
  )

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::TargetGroupStatus, TargetGroupStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", "TargetGroup creation in progress"},
    {Active, "ACTIVE", "TargetGroup is active"},
    {DeleteInProgress, "DELETE_IN_PROGRESS", "TargetGroup deletion in progress"},
    {CreateFailed, "CREATE_FAILED", "TargetGroup creation failed."},
    {DeleteFailed, "DELETE_FAILED", "TargetGroup deletion failed"},
  )

  # Summary information about a target group.
  #
  # For more information, see [Target
  # groups](https://docs.aws.amazon.com/vpc-lattice/latest/ug/target-groups.html)
  # in the *Amazon VPC Lattice User Guide*.
  class TargetGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the target group.
    member id : ::String, "id"

    # The ARN (Amazon Resource Name) of the target group.
    member arn : ::String, "arn"

    # The name of the target group.
    member name : ::String, "name"

    # The target group type.
    member type_ : (AWS::VPCLattice::TargetGroupType | ::String), "type", converter: AWS::VPCLattice::Converters::TargetGroupType

    # The date and time that the target group was created, in ISO-8601
    # format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The port of the target group.
    member port : ::Int32, "port"

    # The protocol of the target group.
    member protocol : (AWS::VPCLattice::TargetGroupProtocol | ::String), "protocol", converter: AWS::VPCLattice::Converters::TargetGroupProtocol

    # The type of IP address used for the target group. The possible values
    # are `IPV4` and `IPV6`. This is an optional parameter. If not
    # specified, the default is `IPV4`.
    member ip_address_type : (AWS::VPCLattice::IpAddressType | ::String), "ipAddressType", converter: AWS::VPCLattice::Converters::IpAddressType

    # The ID of the VPC of the target group.
    member vpc_identifier : ::String, "vpcIdentifier"

    # The date and time that the target group was last updated, in ISO-8601
    # format.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The status.
    member status : (AWS::VPCLattice::TargetGroupStatus | ::String), "status", converter: AWS::VPCLattice::Converters::TargetGroupStatus

    # The Amazon Resource Names (ARNs) of the service.
    member service_arns : ::Array(::String), "serviceArns"

    # The version of the event structure that your Lambda function receives.
    # Supported only if the target group type is `LAMBDA`.
    member lambda_event_structure_version : (AWS::VPCLattice::LambdaEventStructureVersion | ::String), "lambdaEventStructureVersion", converter: AWS::VPCLattice::Converters::LambdaEventStructureVersion

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::TargetGroupType, TargetGroupType,
    {Ip, "IP", "Indicates targets in this target group are IP"},
    {Lambda, "LAMBDA", "Indicates targets in this target group are Lambda"},
    {Instance, "INSTANCE", "Indicates targets in this target group are EC2 instances"},
    {Alb, "ALB", "Indicates target in this target group is an ALB"},
  )

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::TargetStatus, TargetStatus,
    {Draining, "DRAINING", "The target is deregistering and connection draining is in process."},
    {Unavailable, "UNAVAILABLE", "Health checks are disabled."},
    {Healthy, "HEALTHY", "The target is healthy."},
    {Unhealthy, "UNHEALTHY", "The target failed the health check."},
    {Initial, "INITIAL", "The initial health check is in progress."},
    {Unused, "UNUSED", "The target group is not used in a listener rule."},
  )

  # Summary information about a target.
  class TargetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the target. If the target group type is `INSTANCE`, this is
    # an instance ID. If the target group type is `IP`, this is an IP
    # address. If the target group type is `LAMBDA`, this is the ARN of a
    # Lambda function. If the target type is `ALB`, this is the ARN of an
    # Application Load Balancer.
    member id : ::String, "id"

    # The port on which the target is listening.
    member port : ::Int32, "port"

    # The status of the target.
    #
    # - `DRAINING`: The target is being deregistered. No new connections are
    #   sent to this target while current connections are being drained. The
    #   default draining time is 1 minute.
    # - `UNAVAILABLE`: Health checks are unavailable for the target group.
    # - `HEALTHY`: The target is healthy.
    # - `UNHEALTHY`: The target is unhealthy.
    # - `INITIAL`: Initial health checks on the target are being performed.
    # - `UNUSED`: Target group is not used in a service.
    member status : (AWS::VPCLattice::TargetStatus | ::String), "status", converter: AWS::VPCLattice::Converters::TargetStatus

    # The code for why the target status is what it is.
    member reason_code : ::String, "reasonCode"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The service code.
    member service_code : ::String, "serviceCode"

    # The ID of the service quota that was exceeded.
    member quota_code : ::String, "quotaCode"

    # The number of seconds to wait before retrying.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The limit on the number of requests per second was exceeded.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  # Configuration for TXT record-based domain verification method.
  class TxtMethodConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The value that must be added to the TXT record for domain
    # verification.
    member value : ::String, "value", required: true

    # **Required.**
    # The name of the TXT record that must be created for domain
    # verification.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tag keys of the tags to remove.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAccessLogSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the access log subscription.
    member access_log_subscription_identifier : ::String, "accessLogSubscriptionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "accessLogSubscriptionIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the access log destination.
    member destination_arn : ::String, "destinationArn", required: true

    define_shape_methods
  end

  class UpdateAccessLogSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the access log subscription.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the access log subscription.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the resource.
    member resource_id : ::String, "resourceId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the access log subscription.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the access log destination.
    member destination_arn : ::String, "destinationArn", required: true

    define_shape_methods
  end

  class UpdateListenerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the service.
    member service_identifier : ::String, "serviceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceIdentifier"}

    # **Required.**
    # The ID or ARN of the listener.
    member listener_identifier : ::String, "listenerIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "listenerIdentifier"}

    # **Required.**
    # The action for the default rule.
    member default_action : AWS::VPCLattice::RuleAction::Type, "defaultAction", converter: AWS::VPCLattice::RuleAction, required: true

    define_shape_methods
  end

  class UpdateListenerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the listener.
    member arn : ::String, "arn"

    # The ID of the listener.
    member id : ::String, "id"

    # The name of the listener.
    member name : ::String, "name"

    # The protocol of the listener.
    member protocol : (AWS::VPCLattice::ListenerProtocol | ::String), "protocol", converter: AWS::VPCLattice::Converters::ListenerProtocol

    # The listener port.
    member port : ::Int32, "port"

    # The Amazon Resource Name (ARN) of the service.
    member service_arn : ::String, "serviceArn"

    # The ID of the service.
    member service_id : ::String, "serviceId"

    # The action for the default rule.
    member default_action : AWS::VPCLattice::RuleAction::Type, "defaultAction", converter: AWS::VPCLattice::RuleAction

    define_shape_methods
  end

  class UpdateResourceConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource configuration.
    member resource_configuration_identifier : ::String, "resourceConfigurationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceConfigurationIdentifier"}

    # Identifies the resource configuration in one of the following ways:
    #
    # - **Amazon Resource Name (ARN)** - Supported resource-types that are
    #   provisioned by Amazon Web Services services, such as RDS databases,
    #   can be identified by their ARN.
    # - **Domain name** - Any domain name that is publicly resolvable.
    # - **IP address** - For IPv4 and IPv6, only IP addresses in the VPC are
    #   supported.
    member resource_configuration_definition : AWS::VPCLattice::ResourceConfigurationDefinition::Type, "resourceConfigurationDefinition", converter: AWS::VPCLattice::ResourceConfigurationDefinition

    # Indicates whether to add the resource configuration to service
    # networks that are shared with other accounts.
    member allow_association_to_shareable_service_network : ::Bool, "allowAssociationToShareableServiceNetwork"

    # The TCP port ranges that a consumer can use to access a resource
    # configuration. You can separate port ranges with a comma. Example:
    # 1-65535 or 1,2,22-30
    member port_ranges : ::Array(::String), "portRanges"

    define_shape_methods
  end

  class UpdateResourceConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the resource configuration.
    member id : ::String, "id"

    # The name of the resource configuration.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the resource configuration.
    member arn : ::String, "arn"

    # The ID of the resource gateway associated with the resource
    # configuration.
    member resource_gateway_id : ::String, "resourceGatewayId"

    # The ID of the group resource configuration.
    member resource_configuration_group_id : ::String, "resourceConfigurationGroupId"

    # The type of resource configuration.
    #
    # - `SINGLE` - A single resource.
    # - `GROUP` - A group of resources.
    # - `CHILD` - A single resource that is part of a group resource
    #   configuration.
    # - `ARN` - An Amazon Web Services resource.
    # - `CIDR` - A network segment (a range of IP addresses) accessed
    #   through a `Tunnel` VPC endpoint.
    member type_ : (AWS::VPCLattice::ResourceConfigurationType | ::String), "type", converter: AWS::VPCLattice::Converters::ResourceConfigurationType

    # The TCP port ranges that a consumer can use to access a resource
    # configuration. You can separate port ranges with a comma. Example:
    # 1-65535 or 1,2,22-30
    member port_ranges : ::Array(::String), "portRanges"

    # Indicates whether to add the resource configuration to service
    # networks that are shared with other accounts.
    member allow_association_to_shareable_service_network : ::Bool, "allowAssociationToShareableServiceNetwork"

    # The TCP protocol accepted by the specified resource configuration.
    member protocol : (AWS::VPCLattice::ProtocolType | ::String), "protocol", converter: AWS::VPCLattice::Converters::ProtocolType

    # The status of the resource configuration.
    member status : (AWS::VPCLattice::ResourceConfigurationStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ResourceConfigurationStatus

    # The resource configuration.
    member resource_configuration_definition : AWS::VPCLattice::ResourceConfigurationDefinition::Type, "resourceConfigurationDefinition", converter: AWS::VPCLattice::ResourceConfigurationDefinition

    define_shape_methods
  end

  class UpdateResourceGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the resource gateway.
    member resource_gateway_identifier : ::String, "resourceGatewayIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceGatewayIdentifier"}

    # The IDs of the security groups associated with the resource gateway.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # Indicates how DNS is resolved for resource configurations associated
    # with this resource gateway.
    #
    # - `IN_VPC` - DNS resolution occurs privately within the resource
    #   gateway's VPC. Use this when your resource domain names are hosted
    #   in private Route 53 hosted zones or on-premises DNS servers
    #   reachable from the VPC.
    # - `PUBLIC` - DNS resolution occurs against public DNS resolvers. Use
    #   this when your resource domain names are publicly resolvable.
    member resource_config_dns_resolution : (AWS::VPCLattice::ResourceConfigDnsResolution | ::String), "resourceConfigDnsResolution", converter: AWS::VPCLattice::Converters::ResourceConfigDnsResolution

    define_shape_methods
  end

  class UpdateResourceGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the resource gateway.
    member name : ::String, "name"

    # The ID of the resource gateway.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the resource gateway.
    member arn : ::String, "arn"

    # The status of the resource gateway.
    member status : (AWS::VPCLattice::ResourceGatewayStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ResourceGatewayStatus

    # The ID of the VPC for the resource gateway.
    member vpc_id : ::String, "vpcId"

    # The IDs of the VPC subnets for the resource gateway.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The IDs of the security groups associated with the resource gateway.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The type of IP address used by the resource gateway.
    member ip_address_type : (AWS::VPCLattice::IpAddressType | ::String), "ipAddressType", converter: AWS::VPCLattice::Converters::IpAddressType

    # The DNS resolution type for resource configurations that are
    # associated with this resource gateway.
    member resource_config_dns_resolution : (AWS::VPCLattice::ResourceConfigDnsResolution | ::String), "resourceConfigDnsResolution", converter: AWS::VPCLattice::Converters::ResourceConfigDnsResolution

    define_shape_methods
  end

  class UpdateRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the service.
    member service_identifier : ::String, "serviceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceIdentifier"}

    # **Required.**
    # The ID or ARN of the listener.
    member listener_identifier : ::String, "listenerIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "listenerIdentifier"}

    # **Required.**
    # The ID or ARN of the rule.
    member rule_identifier : ::String, "ruleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ruleIdentifier"}

    # The rule match.
    member match : AWS::VPCLattice::RuleMatch::Type, "match", converter: AWS::VPCLattice::RuleMatch

    # The rule priority. A listener can't have multiple rules with the same
    # priority.
    member priority : ::Int32, "priority"

    # Information about the action for the specified listener rule.
    member action : AWS::VPCLattice::RuleAction::Type, "action", converter: AWS::VPCLattice::RuleAction

    define_shape_methods
  end

  class UpdateRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the listener.
    member arn : ::String, "arn"

    # The ID of the listener.
    member id : ::String, "id"

    # The name of the listener.
    member name : ::String, "name"

    # Indicates whether this is the default rule.
    member is_default : ::Bool, "isDefault"

    # The rule match.
    member match : AWS::VPCLattice::RuleMatch::Type, "match", converter: AWS::VPCLattice::RuleMatch

    # The rule priority.
    member priority : ::Int32, "priority"

    # Information about the action for the specified listener rule.
    member action : AWS::VPCLattice::RuleAction::Type, "action", converter: AWS::VPCLattice::RuleAction

    define_shape_methods
  end

  class UpdateServiceNetworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the service network.
    member service_network_identifier : ::String, "serviceNetworkIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceNetworkIdentifier"}

    # **Required.**
    # The type of IAM policy.
    #
    # - `NONE`: The resource does not use an IAM policy. This is the
    #   default.
    # - `AWS_IAM`: The resource uses an IAM policy. When this type is used,
    #   auth is enabled and an auth policy is required.
    member auth_type : (AWS::VPCLattice::AuthType | ::String), "authType", converter: AWS::VPCLattice::Converters::AuthType, required: true

    define_shape_methods
  end

  class UpdateServiceNetworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the service network.
    member id : ::String, "id"

    # The name of the service network.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the service network.
    member arn : ::String, "arn"

    # The type of IAM policy.
    member auth_type : (AWS::VPCLattice::AuthType | ::String), "authType", converter: AWS::VPCLattice::Converters::AuthType

    define_shape_methods
  end

  class UpdateServiceNetworkVpcAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the association.
    member service_network_vpc_association_identifier : ::String, "serviceNetworkVpcAssociationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceNetworkVpcAssociationIdentifier"}

    # The IDs of the security groups.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # Indicates if private DNS is enabled for the VPC association.
    member private_dns_enabled : ::Bool, "privateDnsEnabled"

    # DNS options for the service network VPC association.
    member dns_options : AWS::VPCLattice::DnsOptions, "dnsOptions"

    define_shape_methods
  end

  class UpdateServiceNetworkVpcAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the association.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the association.
    member arn : ::String, "arn"

    # The status. You can retry the operation if the status is
    # `DELETE_FAILED`. However, if you retry it while the status is
    # `DELETE_IN_PROGRESS`, there is no change in the status.
    member status : (AWS::VPCLattice::ServiceNetworkVpcAssociationStatus | ::String), "status", converter: AWS::VPCLattice::Converters::ServiceNetworkVpcAssociationStatus

    # The account that created the association.
    member created_by : ::String, "createdBy"

    # The IDs of the security groups.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # Indicates if private DNS is enabled for the VPC association.
    member private_dns_enabled : ::Bool, "privateDnsEnabled"

    # DNS options for the service network VPC association.
    member dns_options : AWS::VPCLattice::DnsOptions, "dnsOptions"

    define_shape_methods
  end

  class UpdateServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the service.
    member service_identifier : ::String, "serviceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceIdentifier"}

    # The Amazon Resource Name (ARN) of the certificate.
    member certificate_arn : ::String, "certificateArn"

    # The type of IAM policy.
    #
    # - `NONE`: The resource does not use an IAM policy. This is the
    #   default.
    # - `AWS_IAM`: The resource uses an IAM policy. When this type is used,
    #   auth is enabled and an auth policy is required.
    member auth_type : (AWS::VPCLattice::AuthType | ::String), "authType", converter: AWS::VPCLattice::Converters::AuthType

    # The amount of time, in seconds, that a connection can remain idle (no
    # data sent) before VPC Lattice closes it. The valid range is 60 to 600
    # seconds. If you don't specify a value, the default is 60 seconds. This
    # setting does not change the maximum connection duration of 10 minutes;
    # connections are still closed when they reach that limit.
    member idle_timeout_seconds : ::Int32, "idleTimeoutSeconds"

    # The maximum amount of time, in seconds, that a request to the service
    # can take, including a streamed response, before VPC Lattice ends it.
    # The valid range is 60 to 1800 seconds (1 to 30 minutes). If you don't
    # specify a value, the default is 900 seconds (15 minutes). This setting
    # applies to HTTP and HTTPS listeners and has no effect on TLS
    # passthrough listeners.
    member max_request_duration_seconds : ::Int32, "maxRequestDurationSeconds"

    define_shape_methods
  end

  class UpdateServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the service.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the service.
    member arn : ::String, "arn"

    # The name of the service.
    member name : ::String, "name"

    # The custom domain name of the service.
    member custom_domain_name : ::String, "customDomainName"

    # The Amazon Resource Name (ARN) of the certificate.
    member certificate_arn : ::String, "certificateArn"

    # The type of IAM policy.
    member auth_type : (AWS::VPCLattice::AuthType | ::String), "authType", converter: AWS::VPCLattice::Converters::AuthType

    # The amount of time, in seconds, that a connection can remain idle
    # before VPC Lattice closes it.
    member idle_timeout_seconds : ::Int32, "idleTimeoutSeconds"

    # The maximum amount of time, in seconds, that a request to the service
    # can take before VPC Lattice ends it.
    member max_request_duration_seconds : ::Int32, "maxRequestDurationSeconds"

    define_shape_methods
  end

  class UpdateTargetGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the target group.
    member target_group_identifier : ::String, "targetGroupIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "targetGroupIdentifier"}

    # **Required.**
    # The health check configuration.
    member health_check : AWS::VPCLattice::HealthCheckConfig, "healthCheck", required: true

    define_shape_methods
  end

  class UpdateTargetGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the target group.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the target group.
    member arn : ::String, "arn"

    # The name of the target group.
    member name : ::String, "name"

    # The target group type.
    member type_ : (AWS::VPCLattice::TargetGroupType | ::String), "type", converter: AWS::VPCLattice::Converters::TargetGroupType

    # The target group configuration.
    member config : AWS::VPCLattice::TargetGroupConfig, "config"

    # The status.
    member status : (AWS::VPCLattice::TargetGroupStatus | ::String), "status", converter: AWS::VPCLattice::Converters::TargetGroupStatus

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The reason.
    member reason : (AWS::VPCLattice::ValidationExceptionReason | ::String), "reason", converter: AWS::VPCLattice::Converters::ValidationExceptionReason

    # The fields that failed validation.
    member field_list : ::Array(AWS::VPCLattice::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input does not satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Describes a validation failure.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the validation exception.
    member name : ::String, "name", required: true

    # **Required.**
    # Additional information about why the validation failed.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {Other, "other", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::VPCLattice::VerificationStatus, VerificationStatus,
    {Verified, "VERIFIED", ""},
    {Pending, "PENDING", ""},
    {VerificationTimedOut, "VERIFICATION_TIMED_OUT", ""},
  )

  # Describes the weight of a target group.
  class WeightedTargetGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the target group.
    member target_group_identifier : ::String, "targetGroupIdentifier", required: true

    # Only required if you specify multiple target groups for a forward
    # action. The weight determines how requests are distributed to the
    # target group. For example, if you specify two target groups, each with
    # a weight of 10, each target group receives half the requests. If you
    # specify two target groups, one with a weight of 10 and the other with
    # a weight of 20, the target group with a weight of 20 receives twice as
    # many requests as the other target group. If there's only one target
    # group specified, then the default value is 100.
    member weight : ::Int32, "weight"

    define_shape_methods
  end
end
