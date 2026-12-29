require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Route53GlobalResolver
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have permission to perform this operation. Check your IAM
  # permissions and try again.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Summary information about an access source.
  class AccessSourcesItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the access source.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The date and time when the access source was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The unique identifier of the access source.
    member id : ::String, "id", required: true

    # **Required.**
    # The ID of the DNS view that the access source is associated with.
    member dns_view_id : ::String, "dnsViewId", required: true

    # **Required.**
    # The protocol used by the access source.
    member protocol : (AWS::Route53GlobalResolver::DnsProtocol | ::String), "protocol", converter: AWS::Route53GlobalResolver::Converters::DnsProtocol, required: true

    # **Required.**
    # The current status of the access source.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    # **Required.**
    # The date and time when the access source was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The CIDR block that defines the IP address range for the access
    # source.
    member cidr : ::String, "cidr", default: ""

    # The ID of the core network endpoint associated with this access
    # source.
    member core_network_endpoint_id : ::String, "coreNetworkEndpointId"

    # The IP address type of the access source.
    member ip_address_type : (AWS::Route53GlobalResolver::IpAddressType | ::String), "ipAddressType", default: AWS::Route53GlobalResolver::IpAddressType::None, converter: AWS::Route53GlobalResolver::Converters::IpAddressType

    # The name of the access source.
    member name : ::String, "name"

    # The name of the segment associated with this access source.
    member segment : ::String, "segment"

    define_shape_methods
  end

  # Summary information about a token.
  class AccessTokenItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the token.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the token.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The date and time when the token was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The ID of the DNS view associated with the token.
    member dns_view_id : ::String, "dnsViewId", required: true

    # **Required.**
    # The date and time when the token expires.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The ID of the global resolver associated with the token.
    member global_resolver_id : ::String, "globalResolverId", required: true

    # **Required.**
    # The current status of the token.
    member status : (AWS::Route53GlobalResolver::TokenStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::TokenStatus, required: true

    # **Required.**
    # The date and time when the token was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The name of the token.
    member name : ::String, "name"

    define_shape_methods
  end

  class AssociateHostedZoneRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Route 53 private hosted zone to associate with the Route
    # 53 Global Resolver resource.
    member hosted_zone_id : ::String, "hostedZoneId", ignore_serialize: true, required: true, http: {location: :label, wire: "hostedZoneId"}

    # **Required.**
    # An Amazon Resource Name (ARN) of the Route 53 Global Resolver the
    # private hosted zone will be associated to.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # Name for the private hosted zone association.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class AssociateHostedZoneResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID of the association.
    member id : ::String, "id", required: true

    # **Required.**
    # An Amazon Resource Name (ARN) of the Route 53 Global Resolver the
    # private hosted zone is associated to.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # ID of the private hosted zone.
    member hosted_zone_id : ::String, "hostedZoneId", required: true

    # **Required.**
    # Name of the hosted zone (also the domain associated with the hosted
    # zone).
    member hosted_zone_name : ::String, "hostedZoneName", required: true

    # **Required.**
    # Name for the private hosted zone association.
    member name : ::String, "name", required: true

    # **Required.**
    # The date and time the private hosted zone association was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the private hosted zone association was modified.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Aggregate status for all the Amazon Web Services Regions in which the
    # Route 53 Global Resolver exists.
    member status : (AWS::Route53GlobalResolver::HostedZoneAssociationStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::HostedZoneAssociationStatus, required: true

    define_shape_methods
  end

  class BatchCreateFirewallRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `BatchCreateFirewallRuleInputItem` objects contain the information
    # for each Firewall rule.
    member firewall_rules : ::Array(AWS::Route53GlobalResolver::BatchCreateFirewallRuleInputItem), "firewallRules", required: true

    define_shape_methods
  end

  # Information about a DNS Firewall rule to create in a batch operation.
  class BatchCreateFirewallRuleInputItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The action to take when a DNS query matches the firewall rule.
    member action : (AWS::Route53GlobalResolver::FirewallRuleAction | ::String), "action", converter: AWS::Route53GlobalResolver::Converters::FirewallRuleAction, required: true

    # **Required.**
    # A unique string that identifies the request and ensures idempotency.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # A name for the firewall rule.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the DNS view to associate the firewall rule with.
    member dns_view_id : ::String, "dnsViewId", required: true

    # The DNS record type for the custom response when the action is BLOCK.
    member block_override_dns_type : (AWS::Route53GlobalResolver::BlockOverrideDnsQueryType | ::String), "blockOverrideDnsType", converter: AWS::Route53GlobalResolver::Converters::BlockOverrideDnsQueryType

    # The custom domain name for the BLOCK response.
    member block_override_domain : ::String, "blockOverrideDomain"

    # The TTL value for the custom response when the action is BLOCK.
    member block_override_ttl : ::Int32, "blockOverrideTtl"

    # The type of block response to return when the action is BLOCK.
    member block_response : (AWS::Route53GlobalResolver::FirewallBlockResponse | ::String), "blockResponse", converter: AWS::Route53GlobalResolver::Converters::FirewallBlockResponse

    # The confidence threshold for advanced threat detection.
    member confidence_threshold : (AWS::Route53GlobalResolver::ConfidenceThreshold | ::String), "confidenceThreshold", converter: AWS::Route53GlobalResolver::Converters::ConfidenceThreshold

    # A description of the firewall rule.
    member description : ::String, "description"

    # Whether to enable advanced DNS threat protection for the firewall
    # rule.
    member dns_advanced_protection : (AWS::Route53GlobalResolver::DnsAdvancedProtection | ::String), "dnsAdvancedProtection", converter: AWS::Route53GlobalResolver::Converters::DnsAdvancedProtection

    # The ID of the firewall domain list to associate with the rule.
    member firewall_domain_list_id : ::String, "firewallDomainListId"

    # The priority of the firewall rule.
    member priority : ::Int64, "priority"

    # The DNS query type that the firewall rule should match.
    member q_type : ::String, "qType"

    define_shape_methods
  end

  class BatchCreateFirewallRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # High level information about the DNS Firewall rules that failed to
    # create.
    member failures : ::Array(AWS::Route53GlobalResolver::BatchCreateFirewallRuleOutputItem), "failures", required: true

    # **Required.**
    # High level information about the DNS Firewall rules that were created.
    member successes : ::Array(AWS::Route53GlobalResolver::BatchCreateFirewallRuleOutputItem), "successes", required: true

    define_shape_methods
  end

  # Information about the result of creating a DNS Firewall rule in a batch
  # operation.
  class BatchCreateFirewallRuleOutputItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The firewall rule that was created in the batch operation.
    member firewall_rule : AWS::Route53GlobalResolver::BatchCreateFirewallRuleResult, "firewallRule", required: true

    # **Required.**
    # The HTTP response code for the batch operation result.
    member code : ::Int32, "code", required: true

    # A message describing the result of the batch operation, including
    # error details if applicable.
    member message : ::String, "message"

    define_shape_methods
  end

  # The result of creating a firewall rule in a batch operation.
  class BatchCreateFirewallRuleResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The action configured for the created firewall rule.
    member action : (AWS::Route53GlobalResolver::FirewallRuleAction | ::String), "action", converter: AWS::Route53GlobalResolver::Converters::FirewallRuleAction, required: true

    # **Required.**
    # The unique string that identified the request and ensured idempotency.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The name of the created firewall rule.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the DNS view associated with the created firewall rule.
    member dns_view_id : ::String, "dnsViewId", required: true

    # The DNS record type configured for the created firewall rule's custom
    # response.
    member block_override_dns_type : (AWS::Route53GlobalResolver::BlockOverrideDnsQueryType | ::String), "blockOverrideDnsType", converter: AWS::Route53GlobalResolver::Converters::BlockOverrideDnsQueryType

    # The custom domain name configured for the created firewall rule's
    # BLOCK response.
    member block_override_domain : ::String, "blockOverrideDomain"

    # The TTL value configured for the created firewall rule's custom
    # response.
    member block_override_ttl : ::Int32, "blockOverrideTtl"

    # The type of block response configured for the created firewall rule.
    member block_response : (AWS::Route53GlobalResolver::FirewallBlockResponse | ::String), "blockResponse", converter: AWS::Route53GlobalResolver::Converters::FirewallBlockResponse

    # The confidence threshold configured for the created firewall rule's
    # advanced threat detection.
    member confidence_threshold : (AWS::Route53GlobalResolver::ConfidenceThreshold | ::String), "confidenceThreshold", converter: AWS::Route53GlobalResolver::Converters::ConfidenceThreshold

    # The date and time when the firewall rule was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The description of the created firewall rule.
    member description : ::String, "description"

    # Whether advanced DNS threat protection is enabled for the created
    # firewall rule.
    member dns_advanced_protection : (AWS::Route53GlobalResolver::DnsAdvancedProtection | ::String), "dnsAdvancedProtection", converter: AWS::Route53GlobalResolver::Converters::DnsAdvancedProtection

    # The ID of the firewall domain list associated with the created
    # firewall rule.
    member firewall_domain_list_id : ::String, "firewallDomainListId"

    # The unique identifier of the created firewall rule.
    member id : ::String, "id"

    # The name of the managed domain list associated with the created
    # firewall rule.
    member managed_domain_list_name : ::String, "managedDomainListName"

    # The priority of the created firewall rule.
    member priority : ::Int64, "priority"

    # The DNS query type that the created firewall rule matches.
    member query_type : ::String, "queryType"

    # The current status of the created firewall rule.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus

    # The date and time when the firewall rule was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class BatchDeleteFirewallRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array of the DNS Firewall IDs to be deleted.
    member firewall_rules : ::Array(AWS::Route53GlobalResolver::BatchDeleteFirewallRuleInputItem), "firewallRules", required: true

    define_shape_methods
  end

  # Information about a DNS Firewall rule to delete in a batch operation.
  class BatchDeleteFirewallRuleInputItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the DNS Firewall rule to delete.
    member firewall_rule_id : ::String, "firewallRuleId", required: true

    define_shape_methods
  end

  class BatchDeleteFirewallRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # High level information about the DNS Firewall rules that failed to
    # delete.
    member failures : ::Array(AWS::Route53GlobalResolver::BatchDeleteFirewallRuleOutputItem), "failures", required: true

    # **Required.**
    # High level information about the DNS Firewall rules that were deleted
    # successfully.
    member successes : ::Array(AWS::Route53GlobalResolver::BatchDeleteFirewallRuleOutputItem), "successes", required: true

    define_shape_methods
  end

  # The result of deleting a firewall rule in a batch operation.
  class BatchDeleteFirewallRuleOutputItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The firewall rule that was deleted in the batch operation.
    member firewall_rule : AWS::Route53GlobalResolver::BatchDeleteFirewallRuleResult, "firewallRule", required: true

    # **Required.**
    # The response code for the delete operation.
    member code : ::Int32, "code", required: true

    # The response message for the delete operation.
    member message : ::String, "message"

    define_shape_methods
  end

  # Information about a firewall rule that was deleted in a batch operation.
  class BatchDeleteFirewallRuleResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the deleted firewall rule.
    member id : ::String, "id", required: true

    # The unique string that identified the request and ensured idempotency.
    member client_token : ::String, "clientToken"

    # The name of the deleted firewall rule.
    member name : ::String, "name"

    # The final status of the deleted firewall rule.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus

    define_shape_methods
  end

  class BatchUpdateFirewallRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The DNS Firewall rule IDs to be updated.
    member firewall_rules : ::Array(AWS::Route53GlobalResolver::BatchUpdateFirewallRuleInputItem), "firewallRules", required: true

    define_shape_methods
  end

  # Information for updating a firewall rule in a batch operation.
  class BatchUpdateFirewallRuleInputItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the firewall rule to update.
    member firewall_rule_id : ::String, "firewallRuleId", required: true

    # The action to take when a DNS query matches the firewall rule.
    member action : (AWS::Route53GlobalResolver::FirewallRuleAction | ::String), "action", converter: AWS::Route53GlobalResolver::Converters::FirewallRuleAction

    # The DNS record type for the custom response when the action is BLOCK.
    member block_override_dns_type : (AWS::Route53GlobalResolver::BlockOverrideDnsQueryType | ::String), "blockOverrideDnsType", converter: AWS::Route53GlobalResolver::Converters::BlockOverrideDnsQueryType

    # The custom domain name for the BLOCK response.
    member block_override_domain : ::String, "blockOverrideDomain"

    # The TTL value for the custom response when the action is BLOCK.
    member block_override_ttl : ::Int32, "blockOverrideTtl"

    # The type of block response to return when the action is BLOCK.
    member block_response : (AWS::Route53GlobalResolver::FirewallBlockResponse | ::String), "blockResponse", converter: AWS::Route53GlobalResolver::Converters::FirewallBlockResponse

    # The confidence threshold for advanced threat detection.
    member confidence_threshold : (AWS::Route53GlobalResolver::ConfidenceThreshold | ::String), "confidenceThreshold", converter: AWS::Route53GlobalResolver::Converters::ConfidenceThreshold

    # A description of the firewall rule.
    member description : ::String, "description"

    # Whether to enable advanced DNS threat protection for the firewall
    # rule.
    member dns_advanced_protection : (AWS::Route53GlobalResolver::DnsAdvancedProtection | ::String), "dnsAdvancedProtection", converter: AWS::Route53GlobalResolver::Converters::DnsAdvancedProtection

    # A name for the firewall rule.
    member name : ::String, "name"

    # The priority of the firewall rule.
    member priority : ::Int64, "priority"

    define_shape_methods
  end

  class BatchUpdateFirewallRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # High level information about the DNS Firewall rules that failed to
    # update.
    member failures : ::Array(AWS::Route53GlobalResolver::BatchUpdateFirewallRuleOutputItem), "failures", required: true

    # **Required.**
    # High level information about the DNS Firewall rules that were
    # successfully updated.
    member successes : ::Array(AWS::Route53GlobalResolver::BatchUpdateFirewallRuleOutputItem), "successes", required: true

    define_shape_methods
  end

  # The result of updating a firewall rule in a batch operation.
  class BatchUpdateFirewallRuleOutputItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The firewall rule that was updated in the batch operation.
    member firewall_rule : AWS::Route53GlobalResolver::BatchUpdateFirewallRuleResult, "firewallRule", required: true

    # **Required.**
    # The response code for the update operation.
    member code : ::Int32, "code", required: true

    # The response message for the update operation.
    member message : ::String, "message"

    define_shape_methods
  end

  # Information about a firewall rule that was updated in a batch operation.
  class BatchUpdateFirewallRuleResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the updated firewall rule.
    member id : ::String, "id", required: true

    # The action configured for the updated firewall rule.
    member action : (AWS::Route53GlobalResolver::FirewallRuleAction | ::String), "action", converter: AWS::Route53GlobalResolver::Converters::FirewallRuleAction

    # The DNS record type configured for the updated firewall rule's custom
    # response.
    member block_override_dns_type : (AWS::Route53GlobalResolver::BlockOverrideDnsQueryType | ::String), "blockOverrideDnsType", converter: AWS::Route53GlobalResolver::Converters::BlockOverrideDnsQueryType

    # The custom domain name configured for the updated firewall rule's
    # BLOCK response.
    member block_override_domain : ::String, "blockOverrideDomain"

    # The TTL value configured for the updated firewall rule's custom
    # response.
    member block_override_ttl : ::Int32, "blockOverrideTtl"

    # The type of block response configured for the updated firewall rule.
    member block_response : (AWS::Route53GlobalResolver::FirewallBlockResponse | ::String), "blockResponse", converter: AWS::Route53GlobalResolver::Converters::FirewallBlockResponse

    # The unique string that identified the request and ensured idempotency.
    member client_token : ::String, "clientToken"

    # The confidence threshold configured for the updated firewall rule's
    # advanced threat detection.
    member confidence_threshold : (AWS::Route53GlobalResolver::ConfidenceThreshold | ::String), "confidenceThreshold", converter: AWS::Route53GlobalResolver::Converters::ConfidenceThreshold

    # The date and time when the firewall rule was originally created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The description of the updated firewall rule.
    member description : ::String, "description"

    # Whether advanced DNS threat protection is enabled for the updated
    # firewall rule.
    member dns_advanced_protection : (AWS::Route53GlobalResolver::DnsAdvancedProtection | ::String), "dnsAdvancedProtection", converter: AWS::Route53GlobalResolver::Converters::DnsAdvancedProtection

    # The ID of the firewall domain list associated with the updated
    # firewall rule.
    member firewall_domain_list_id : ::String, "firewallDomainListId"

    # The name of the updated firewall rule.
    member name : ::String, "name"

    # The priority of the updated firewall rule.
    member priority : ::Int64, "priority"

    # The ID of the DNS view associated with the updated firewall rule.
    member dns_view_id : ::String, "dnsViewId"

    # The DNS query type that the updated firewall rule matches.
    member query_type : ::String, "queryType"

    # The current status of the updated firewall rule.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus

    # The date and time when the firewall rule was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53GlobalResolver::BlockOverrideDnsQueryType, BlockOverrideDnsQueryType,
    {Cname, "CNAME", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53GlobalResolver::CRResourceStatus, CRResourceStatus,
    {Creating, "CREATING", ""},
    {Operational, "OPERATIONAL", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53GlobalResolver::ConfidenceThreshold, ConfidenceThreshold,
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The type of the conflicting resource.
    member resource_type : ::String, "resourceType"

    # The ID of the conflicting resource.
    member resource_id : ::String, "resourceId"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource. This can
  # occur when trying to modify a resource that is not in a valid state for
  # the requested operation.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # A DNS IP address configuration that you provide when you create a core
  # network endpoint. Each item specifies an IP address for the endpoint to
  # receive DNS queries, along with its DNS label, and the scope and Amazon
  # Web Services Regions in which the address applies.
  class CoreNetworkEndpointDnsIpInputItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The DNS label to associate with the IP address.
    member dns_label : ::String, "dnsLabel", required: true

    # **Required.**
    # Indicates whether the IP address applies to all Amazon Web Services
    # Regions or only to the specific Regions that you identify. When the
    # value is `REGIONAL`, the Regions are listed in the `regions` field.
    member region_scope : (AWS::Route53GlobalResolver::RegionScopeType | ::String), "regionScope", converter: AWS::Route53GlobalResolver::Converters::RegionScopeType, required: true

    # The IPv4 address for the core network endpoint to receive DNS queries.
    member ipv4_address : ::String, "ipv4Address"

    # The IPv6 address for the core network endpoint to receive DNS queries.
    member ipv6_address : ::String, "ipv6Address"

    # The Amazon Web Services Regions in which the IP address applies when
    # the region scope is `REGIONAL`.
    member regions : ::Array(::String), "regions"

    define_shape_methods
  end

  # A DNS IP address configuration returned for a core network endpoint.
  # Each item describes an IP address that the endpoint uses to receive DNS
  # queries, along with its DNS label and name, and the scope and Amazon Web
  # Services Regions in which the address applies.
  class CoreNetworkEndpointDnsIpItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The DNS label associated with the IP address.
    member dns_label : ::String, "dnsLabel", required: true

    # **Required.**
    # Indicates whether the IP address applies to all Amazon Web Services
    # Regions or only to the specific Regions that you identify. When the
    # value is `REGIONAL`, the Regions are listed in the `regions` field.
    member region_scope : (AWS::Route53GlobalResolver::RegionScopeType | ::String), "regionScope", converter: AWS::Route53GlobalResolver::Converters::RegionScopeType, required: true

    # The IPv4 address that the core network endpoint uses to receive DNS
    # queries.
    member ipv4_address : ::String, "ipv4Address"

    # The IPv6 address that the core network endpoint uses to receive DNS
    # queries.
    member ipv6_address : ::String, "ipv6Address"

    # The fully qualified DNS name associated with the IP address.
    member dns_name : ::String, "dnsName"

    # The Amazon Web Services Regions in which the IP address applies when
    # the region scope is `REGIONAL`.
    member regions : ::Array(::String), "regions"

    define_shape_methods
  end

  # Summary information about a core network endpoint. Route 53 Global
  # Resolver returns one of these items for each endpoint in the response to
  # a `ListCoreNetworkEndpoints` request. Each item describes the endpoint's
  # identifiers, the Global Resolver and Cloud WAN core network that it
  # connects, its DNS IP addresses, and its current status.
  class CoreNetworkEndpointsItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the core network endpoint.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The Amazon Web Services Regions in which the core network endpoint is
    # available.
    member available_regions : ::Array(::String), "availableRegions", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Cloud WAN core network that the
    # endpoint connects to.
    member core_network_arn : ::String, "coreNetworkArn", required: true

    # **Required.**
    # The date and time when the core network endpoint was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The identifier of the Route 53 Global Resolver that the core network
    # endpoint is associated with.
    member global_resolver_id : ::String, "globalResolverId", required: true

    # **Required.**
    # The unique identifier of the core network endpoint.
    member id : ::String, "id", required: true

    # **Required.**
    # The DNS IP addresses that the core network endpoint uses to receive
    # DNS queries.
    member ip_addresses : ::Array(AWS::Route53GlobalResolver::CoreNetworkEndpointDnsIpItem), "ipAddresses", required: true

    # **Required.**
    # The current status of the core network endpoint.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    # **Required.**
    # The date and time when the core network endpoint was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The name of the core network endpoint.
    member name : ::String, "name"

    define_shape_methods
  end

  class CreateAccessSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The IP address or CIDR range that is allowed to send DNS queries to
    # the Route 53 Global Resolver.
    member cidr : ::String, "cidr"

    # A unique string that identifies the request and ensures idempotency.
    member client_token : ::String, "clientToken"

    # The IP address type for this access source. Valid values are IPV4,
    # IPV6, and NONE. If you provide a CIDR range, this defaults to IPV4;
    # otherwise it defaults to NONE.
    member ip_address_type : (AWS::Route53GlobalResolver::IpAddressType | ::String), "ipAddressType", converter: AWS::Route53GlobalResolver::Converters::IpAddressType

    # A descriptive name for the access source.
    member name : ::String, "name"

    # The ID of the core network endpoint to associate with this access
    # source.
    member core_network_endpoint_id : ::String, "coreNetworkEndpointId"

    # The name of the segment to associate with this access source.
    member segment : ::String, "segment"

    # **Required.**
    # The ID of the DNS view to associate with this access source.
    member dns_view_id : ::String, "dnsViewId", required: true

    # **Required.**
    # The DNS protocol that is permitted for this access source. Valid
    # values are Do53 (DNS over port 53), DoT (DNS over TLS), and DoH (DNS
    # over HTTPS).
    member protocol : (AWS::Route53GlobalResolver::DnsProtocol | ::String), "protocol", converter: AWS::Route53GlobalResolver::Converters::DnsProtocol, required: true

    # Tags to associate with the access source.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAccessSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the access source.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The date and time when the access source was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The unique identifier for the access source.
    member id : ::String, "id", required: true

    # **Required.**
    # The ID of the DNS view associated with this access source.
    member dns_view_id : ::String, "dnsViewId", required: true

    # **Required.**
    # The DNS protocol that is permitted for this access source (Do53, DoT,
    # or DoH).
    member protocol : (AWS::Route53GlobalResolver::DnsProtocol | ::String), "protocol", converter: AWS::Route53GlobalResolver::Converters::DnsProtocol, required: true

    # **Required.**
    # The operational status of the access source.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    # **Required.**
    # The date and time when the access source was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The IP address or CIDR range that is allowed to send DNS queries to
    # the Route 53 Global Resolver.
    member cidr : ::String, "cidr", default: ""

    # The IP address type for this access source. Valid values are IPV4,
    # IPV6, and NONE.
    member ip_address_type : (AWS::Route53GlobalResolver::IpAddressType | ::String), "ipAddressType", default: AWS::Route53GlobalResolver::IpAddressType::None, converter: AWS::Route53GlobalResolver::Converters::IpAddressType

    # The ID of the core network endpoint associated with this access
    # source.
    member core_network_endpoint_id : ::String, "coreNetworkEndpointId"

    # The name of the segment associated with this access source.
    member segment : ::String, "segment"

    # The descriptive name of the access source.
    member name : ::String, "name"

    define_shape_methods
  end

  class CreateAccessTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier to ensure idempotency. This means
    # that making the same request multiple times with the same
    # `clientToken` has the same result every time.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The ID of the DNS view to associate with this token.
    member dns_view_id : ::String, "dnsViewId", ignore_serialize: true, required: true, http: {location: :label, wire: "dnsViewId"}

    # The date and time when the token expires. Tokens can have a minimum
    # expiration of 30 days and maximum of 365 days from creation.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::DateTimeStringConverter

    # A descriptive name for the access token.
    member name : ::String, "name"

    # An array of user-defined keys and optional values. These tags can be
    # used for categorization and organization.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAccessTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the access token.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the access token.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The date and time when the access token was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The ID of the DNS view associated with this access token.
    member dns_view_id : ::String, "dnsViewId", required: true

    # **Required.**
    # The date and time when the access token expires.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The operational status of the access token.
    member status : (AWS::Route53GlobalResolver::TokenStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::TokenStatus, required: true

    # **Required.**
    # The access token value. This token should be included in DoH and DoT
    # requests for authentication. Keep this value secure as it provides
    # access to your Route 53 Global Resolver.
    member value : ::String, "value", required: true

    # The unique string that identifies the request and ensures idempotency.
    member client_token : ::String, "clientToken"

    # The name of the access token.
    member name : ::String, "name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", dns_view_id="
      @dns_view_id.inspect(io)
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ">"
    end
  end

  class CreateCoreNetworkEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that ensures the request is
    # idempotent. Making the same request multiple times with the same
    # `clientToken` produces the same result every time.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services Cloud WAN
    # core network to connect to this endpoint.
    member core_network_arn : ::String, "coreNetworkArn", required: true

    # **Required.**
    # The ID of the Route 53 Global Resolver to associate with this core
    # network endpoint.
    member global_resolver_id : ::String, "globalResolverId", required: true

    # **Required.**
    # The IP addresses that the core network endpoint uses to resolve DNS
    # queries within the Amazon Web Services Cloud WAN core network.
    member ip_addresses : ::Array(AWS::Route53GlobalResolver::CoreNetworkEndpointDnsIpInputItem), "ipAddresses", required: true

    # A descriptive name for the core network endpoint.
    member name : ::String, "name"

    # An array of user-defined keys and optional values that you can use to
    # categorize and organize the core network endpoint.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCoreNetworkEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the core network endpoint.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The Amazon Web Services Regions in which the core network endpoint is
    # available.
    member available_regions : ::Array(::String), "availableRegions", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services Cloud WAN
    # core network connected to the endpoint.
    member core_network_arn : ::String, "coreNetworkArn", required: true

    # **Required.**
    # The date and time when the core network endpoint was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The ID of the Route 53 Global Resolver associated with the core
    # network endpoint.
    member global_resolver_id : ::String, "globalResolverId", required: true

    # **Required.**
    # The unique identifier of the core network endpoint.
    member id : ::String, "id", required: true

    # **Required.**
    # The IP addresses that the core network endpoint uses to resolve DNS
    # queries within the Amazon Web Services Cloud WAN core network.
    member ip_addresses : ::Array(AWS::Route53GlobalResolver::CoreNetworkEndpointDnsIpItem), "ipAddresses", required: true

    # **Required.**
    # The current status of the core network endpoint.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    # **Required.**
    # The date and time when the core network endpoint was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The name of the core network endpoint.
    member name : ::String, "name"

    define_shape_methods
  end

  class CreateDNSViewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Route 53 Global Resolver to associate with this DNS
    # view.
    member global_resolver_id : ::String, "globalResolverId", ignore_serialize: true, required: true, http: {location: :label, wire: "globalResolverId"}

    # A unique string that identifies the request and ensures idempotency.
    member client_token : ::String, "clientToken"

    # **Required.**
    # A descriptive name for the DNS view.
    member name : ::String, "name", required: true

    # Whether to enable DNSSEC validation for DNS queries in this DNS view.
    # When enabled, the resolver verifies the authenticity and integrity of
    # DNS responses from public name servers for DNSSEC-signed domains.
    member dnssec_validation : (AWS::Route53GlobalResolver::DnsSecValidationType | ::String), "dnssecValidation", converter: AWS::Route53GlobalResolver::Converters::DnsSecValidationType

    # Whether to enable EDNS Client Subnet injection for DNS queries in this
    # DNS view. When enabled, client subnet information is forwarded to
    # provide more accurate geographic-based DNS responses.
    member edns_client_subnet : (AWS::Route53GlobalResolver::EdnsClientSubnetType | ::String), "ednsClientSubnet", converter: AWS::Route53GlobalResolver::Converters::EdnsClientSubnetType

    # Determines the behavior when Route 53 Global Resolver cannot apply DNS
    # firewall rules due to service impairment. When enabled, DNS queries
    # are allowed through; when disabled, queries are blocked.
    member firewall_rules_fail_open : (AWS::Route53GlobalResolver::FirewallRulesFailOpenType | ::String), "firewallRulesFailOpen", converter: AWS::Route53GlobalResolver::Converters::FirewallRulesFailOpenType

    # An optional description for the DNS view.
    member description : ::String, "description"

    # Tags to associate with the DNS view.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDNSViewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the DNS view.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the DNS view.
    member arn : ::String, "arn", required: true

    # **Required.**
    # Whether DNSSEC validation is enabled for DNS queries in this DNS view.
    member dnssec_validation : (AWS::Route53GlobalResolver::DnsSecValidationType | ::String), "dnssecValidation", converter: AWS::Route53GlobalResolver::Converters::DnsSecValidationType, required: true

    # **Required.**
    # Whether EDNS Client Subnet injection is enabled for DNS queries in
    # this DNS view.
    member edns_client_subnet : (AWS::Route53GlobalResolver::EdnsClientSubnetType | ::String), "ednsClientSubnet", converter: AWS::Route53GlobalResolver::Converters::EdnsClientSubnetType, required: true

    # **Required.**
    # The behavior when Route 53 Global Resolver cannot apply DNS firewall
    # rules due to service impairment.
    member firewall_rules_fail_open : (AWS::Route53GlobalResolver::FirewallRulesFailOpenType | ::String), "firewallRulesFailOpen", converter: AWS::Route53GlobalResolver::Converters::FirewallRulesFailOpenType, required: true

    # **Required.**
    # The descriptive name of the DNS view.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the Route 53 Global Resolver instance the DNS view is
    # created for.
    member global_resolver_id : ::String, "globalResolverId", required: true

    # **Required.**
    # The date and time when the DNS view was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the DNS view was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The operational status of the DNS view.
    member status : (AWS::Route53GlobalResolver::ProfileResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::ProfileResourceStatus, required: true

    # The unique string that identifies the request and ensures idempotency.
    member client_token : ::String, "clientToken"

    # The description of the DNS view.
    member description : ::String, "description"

    define_shape_methods
  end

  class CreateFirewallDomainListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier to ensure idempotency. This means
    # that making the same request multiple times with the same
    # `clientToken` has the same result every time.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The ID of the Route 53 Global Resolver that the domain list will be
    # associated with.
    member global_resolver_id : ::String, "globalResolverId", ignore_serialize: true, required: true, http: {location: :label, wire: "globalResolverId"}

    # An optional description for the firewall domain list.
    member description : ::String, "description"

    # **Required.**
    # A descriptive name for the firewall domain list.
    member name : ::String, "name", required: true

    # An array of user-defined keys and optional values. These tags can be
    # used for categorization and organization.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateFirewallDomainListResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An Amazon Resource Name (ARN) for the domain list.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the Route 53 Global Resolver that the domain list is
    # associated with.
    member global_resolver_id : ::String, "globalResolverId", required: true

    # **Required.**
    # The time and date the domain list was created on.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Number of domains in the domain list.
    member domain_count : ::Int32, "domainCount", required: true

    # **Required.**
    # ID of the domain list.
    member id : ::String, "id", required: true

    # **Required.**
    # Name of the domain list.
    member name : ::String, "name", required: true

    # **Required.**
    # Creation status of the domain list.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    # **Required.**
    # The time and date the domain list was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Description for the domain list.
    member description : ::String, "description"

    define_shape_methods
  end

  class CreateFirewallRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The action that DNS Firewall should take on a DNS query when it
    # matches one of the domains in the rule's domain list:
    #
    # - `ALLOW` - Permit the request to go through.
    # - `ALERT` - Permit the request and send metrics and logs to
    #   CloudWatch.
    # - `BLOCK` - Disallow the request. This option requires additional
    #   details in the rule's `BlockResponse`.
    member action : (AWS::Route53GlobalResolver::FirewallRuleAction | ::String), "action", converter: AWS::Route53GlobalResolver::Converters::FirewallRuleAction, required: true

    # The DNS record's type. This determines the format of the record value
    # that you provided in `BlockOverrideDomain`. Used for the rule action
    # `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    #
    # This setting is required if the `BlockResponse` setting is `OVERRIDE`.
    member block_override_dns_type : (AWS::Route53GlobalResolver::BlockOverrideDnsQueryType | ::String), "blockOverrideDnsType", converter: AWS::Route53GlobalResolver::Converters::BlockOverrideDnsQueryType

    # The custom DNS record to send back in response to the query. Used for
    # the rule action `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    #
    # This setting is required if the `BlockResponse` setting is `OVERRIDE`.
    member block_override_domain : ::String, "blockOverrideDomain"

    # The recommended amount of time, in seconds, for the DNS resolver or
    # web browser to cache the provided override record. Used for the rule
    # action `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    #
    # This setting is required if the `BlockResponse` setting is `OVERRIDE`.
    member block_override_ttl : ::Int32, "blockOverrideTtl"

    # The response to return when the action is BLOCK. Valid values are
    # NXDOMAIN (domain does not exist), NODATA (domain exists but no
    # records), or OVERRIDE (return custom response).
    member block_response : (AWS::Route53GlobalResolver::FirewallBlockResponse | ::String), "blockResponse", converter: AWS::Route53GlobalResolver::Converters::FirewallBlockResponse

    # A unique, case-sensitive identifier to ensure idempotency. This means
    # that making the same request multiple times with the same
    # `clientToken` has the same result every time.
    member client_token : ::String, "clientToken"

    # The confidence threshold for advanced threat detection. Valid values
    # are HIGH, MEDIUM, or LOW, indicating the accuracy level required for
    # threat detection.
    member confidence_threshold : (AWS::Route53GlobalResolver::ConfidenceThreshold | ::String), "confidenceThreshold", converter: AWS::Route53GlobalResolver::Converters::ConfidenceThreshold

    # An optional description for the firewall rule.
    member description : ::String, "description"

    # Whether to enable advanced DNS threat protection for this rule.
    # Advanced protection can detect and block DNS tunneling and Domain
    # Generation Algorithm (DGA) threats.
    member dns_advanced_protection : (AWS::Route53GlobalResolver::DnsAdvancedProtection | ::String), "dnsAdvancedProtection", converter: AWS::Route53GlobalResolver::Converters::DnsAdvancedProtection

    # The ID of the firewall domain list to use in this rule.
    member firewall_domain_list_id : ::String, "firewallDomainListId"

    # **Required.**
    # A descriptive name for the firewall rule.
    member name : ::String, "name", required: true

    # The priority of this rule. Rules are evaluated in priority order, with
    # lower numbers having higher priority. When a DNS query matches
    # multiple rules, the rule with the highest priority (lowest number) is
    # applied.
    member priority : ::Int64, "priority"

    # **Required.**
    # The ID of the DNS view to associate with this firewall rule.
    member dns_view_id : ::String, "dnsViewId", required: true

    # The DNS query type to match for this rule. Examples include A (IPv4
    # address), AAAA (IPv6 address), MX (mail exchange), or TXT (text
    # record).
    member q_type : ::String, "qType"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateFirewallRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The action that DNS Firewall takes on DNS queries that match this
    # rule.
    member action : (AWS::Route53GlobalResolver::FirewallRuleAction | ::String), "action", converter: AWS::Route53GlobalResolver::Converters::FirewallRuleAction, required: true

    # **Required.**
    # The date and time when the firewall rule was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The unique identifier for the firewall rule.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the firewall rule.
    member name : ::String, "name", required: true

    # **Required.**
    # The priority of the firewall rule.
    member priority : ::Int64, "priority", required: true

    # **Required.**
    # The ID of the DNS view associated with this firewall rule.
    member dns_view_id : ::String, "dnsViewId", required: true

    # **Required.**
    # The operational status of the firewall rule.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    # **Required.**
    # The date and time when the firewall rule was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The DNS record type for the custom response when blockResponse is
    # OVERRIDE.
    member block_override_dns_type : (AWS::Route53GlobalResolver::BlockOverrideDnsQueryType | ::String), "blockOverrideDnsType", converter: AWS::Route53GlobalResolver::Converters::BlockOverrideDnsQueryType

    # The custom domain to return when the action is BLOCK and blockResponse
    # is OVERRIDE.
    member block_override_domain : ::String, "blockOverrideDomain"

    # The time-to-live (TTL) value for the custom response when
    # blockResponse is OVERRIDE.
    member block_override_ttl : ::Int32, "blockOverrideTtl"

    # The response to return when the action is BLOCK.
    member block_response : (AWS::Route53GlobalResolver::FirewallBlockResponse | ::String), "blockResponse", converter: AWS::Route53GlobalResolver::Converters::FirewallBlockResponse

    # The confidence threshold for advanced threat detection.
    member confidence_threshold : (AWS::Route53GlobalResolver::ConfidenceThreshold | ::String), "confidenceThreshold", converter: AWS::Route53GlobalResolver::Converters::ConfidenceThreshold

    # The description of the firewall rule.
    member description : ::String, "description"

    # Whether advanced DNS threat protection is enabled for this rule.
    member dns_advanced_protection : (AWS::Route53GlobalResolver::DnsAdvancedProtection | ::String), "dnsAdvancedProtection", converter: AWS::Route53GlobalResolver::Converters::DnsAdvancedProtection

    # The ID of the firewall domain list used in this rule.
    member firewall_domain_list_id : ::String, "firewallDomainListId"

    # The DNS query type that this rule matches.
    member query_type : ::String, "queryType"

    define_shape_methods
  end

  class CreateGlobalResolverRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique string that identifies the request and ensures idempotency.
    # If you make multiple requests with the same client token, only one
    # Route 53 Global Resolver is created.
    member client_token : ::String, "clientToken"

    # An optional description for the Route 53 Global Resolver instance.
    # Maximum length of 1024 characters.
    member description : ::String, "description"

    # The IP address type for the Route 53 Global Resolver. Valid values are
    # IPV4 (default) or DUAL_STACK for both IPv4 and IPv6 support.
    member ip_address_type : (AWS::Route53GlobalResolver::GlobalResolverIpAddressType | ::String), "ipAddressType", converter: AWS::Route53GlobalResolver::Converters::GlobalResolverIpAddressType

    # Specifies the public IP connectivity to configure for the Route 53
    # Global Resolver. Public IP addresses let DNS clients send queries to
    # the resolver over the internet. Valid values are the following:
    #
    # - `ENABLED_RESERVED` - Public IP connectivity is enabled, and the
    #   global anycast public IP addresses are reserved for the Route 53
    #   Global Resolver.
    # - `DISABLED_RESERVED` - Public IP connectivity is disabled, and the
    #   global anycast public IP addresses remain reserved for the Route 53
    #   Global Resolver.
    # - `DISABLED_RELEASED` - Public IP connectivity is disabled, and the
    #   global anycast public IP addresses are released.
    member public_ip_status : (AWS::Route53GlobalResolver::PublicIpStatus | ::String), "publicIpStatus", converter: AWS::Route53GlobalResolver::Converters::PublicIpStatus

    # **Required.**
    # A descriptive name for the Route 53 Global Resolver instance. Maximum
    # length of 64 characters.
    member name : ::String, "name", required: true

    # The Amazon Web Services Region where query resolution logs and metrics
    # will be aggregated and delivered. If not specified, logging is not
    # enabled.
    member observability_region : ::String, "observabilityRegion"

    # **Required.**
    # List of Amazon Web Services Regions where the Route 53 Global Resolver
    # will operate. The resolver will be distributed across these Regions to
    # provide global availability and low-latency DNS resolution.
    member regions : ::Array(::String), "regions", required: true

    # Tags to associate with the Route 53 Global Resolver. Tags are
    # key-value pairs that help you organize and identify your resources.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateGlobalResolverResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the Route 53 Global Resolver.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Route 53 Global Resolver.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique string that identifies the request and ensures idempotency.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The date and time when the Route 53 Global Resolver was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The hostname that DNS clients should use for TLS certificate
    # validation when connecting to the Route 53 Global Resolver. This value
    # resolves to the global anycast IP addresses for the resolver.
    member dns_name : ::String, "dnsName", required: true

    # **Required.**
    # The global anycast IPv4 addresses associated with the Route 53 Global
    # Resolver. DNS clients can send queries to these addresses from
    # anywhere on the internet.
    member ipv4_addresses : ::Array(::String), "ipv4Addresses", required: true

    # **Required.**
    # The name of the Route 53 Global Resolver.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Web Services Regions where the Route 53 Global Resolver is
    # deployed and operational.
    member regions : ::Array(::String), "regions", required: true

    # **Required.**
    # The current status of the Route 53 Global Resolver. Possible values
    # are CREATING (being provisioned), UPDATING (being modified),
    # OPERATIONAL (ready to serve queries), or DELETING (being removed).
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    # **Required.**
    # The date and time when the Route 53 Global Resolver was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the Route 53 Global Resolver.
    member description : ::String, "description"

    # The IP address type configured for the Route 53 Global Resolver (IPV4
    # or DUAL_STACK).
    member ip_address_type : (AWS::Route53GlobalResolver::GlobalResolverIpAddressType | ::String), "ipAddressType", converter: AWS::Route53GlobalResolver::Converters::GlobalResolverIpAddressType

    # The public IP connectivity configured for the Route 53 Global
    # Resolver. Public IP addresses let DNS clients send queries to the
    # resolver over the internet. Valid values are the following:
    #
    # - `ENABLED_RESERVED` - Public IP connectivity is enabled, and the
    #   global anycast public IP addresses are reserved for the Route 53
    #   Global Resolver.
    # - `DISABLED_RESERVED` - Public IP connectivity is disabled, and the
    #   global anycast public IP addresses remain reserved for the Route 53
    #   Global Resolver.
    # - `DISABLED_RELEASED` - Public IP connectivity is disabled, and the
    #   global anycast public IP addresses are released.
    member public_ip_status : (AWS::Route53GlobalResolver::PublicIpStatus | ::String), "publicIpStatus", converter: AWS::Route53GlobalResolver::Converters::PublicIpStatus

    # The global anycast IPv6 addresses associated with the Route 53 Global
    # Resolver. This field is only populated when ipAddressType is
    # DUAL_STACK. DNS clients can send queries to these addresses from
    # anywhere on the internet.
    member ipv6_addresses : ::Array(::String), "ipv6Addresses"

    # The Amazon Web Services Region where observability data for the Route
    # 53 Global Resolver is stored.
    member observability_region : ::String, "observabilityRegion"

    define_shape_methods
  end

  # Summary information about a DNS view.
  class DNSViewSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the DNS view.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the DNS view.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique string that identifies the request and ensures idempotency.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # Whether DNSSEC validation is enabled for the DNS view.
    member dnssec_validation : (AWS::Route53GlobalResolver::DnsSecValidationType | ::String), "dnssecValidation", converter: AWS::Route53GlobalResolver::Converters::DnsSecValidationType, required: true

    # **Required.**
    # Whether EDNS Client Subnet injection is enabled for the DNS view.
    member edns_client_subnet : (AWS::Route53GlobalResolver::EdnsClientSubnetType | ::String), "ednsClientSubnet", converter: AWS::Route53GlobalResolver::Converters::EdnsClientSubnetType, required: true

    # **Required.**
    # Whether firewall rules fail open when they cannot be evaluated.
    member firewall_rules_fail_open : (AWS::Route53GlobalResolver::FirewallRulesFailOpenType | ::String), "firewallRulesFailOpen", converter: AWS::Route53GlobalResolver::Converters::FirewallRulesFailOpenType, required: true

    # **Required.**
    # The name of the DNS view.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the global resolver that the DNS view is associated with.
    member global_resolver_id : ::String, "globalResolverId", required: true

    # **Required.**
    # The date and time when the DNS view was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the DNS view was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The current status of the DNS view.
    member status : (AWS::Route53GlobalResolver::ProfileResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::ProfileResourceStatus, required: true

    # A description of the DNS view.
    member description : ::String, "description"

    define_shape_methods
  end

  class DeleteAccessSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the access source to delete.
    member access_source_id : ::String, "accessSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "accessSourceId"}

    define_shape_methods
  end

  class DeleteAccessSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the deleted access source.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The date and time when the access source was originally created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The unique identifier of the deleted access source.
    member id : ::String, "id", required: true

    # **Required.**
    # The ID of the DNS view that was associated with the deleted access
    # source.
    member dns_view_id : ::String, "dnsViewId", required: true

    # **Required.**
    # The DNS protocol that was permitted for the deleted access source.
    member protocol : (AWS::Route53GlobalResolver::DnsProtocol | ::String), "protocol", converter: AWS::Route53GlobalResolver::Converters::DnsProtocol, required: true

    # **Required.**
    # The final status of the deleted access source.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    # **Required.**
    # The date and time when the access source was last updated before
    # deletion.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The IP address or CIDR range of the deleted access source.
    member cidr : ::String, "cidr", default: ""

    # The ID of the core network endpoint associated with this access
    # source.
    member core_network_endpoint_id : ::String, "coreNetworkEndpointId"

    # The IP address type of the deleted access source. Valid values are
    # IPV4, IPV6, and NONE.
    member ip_address_type : (AWS::Route53GlobalResolver::IpAddressType | ::String), "ipAddressType", default: AWS::Route53GlobalResolver::IpAddressType::None, converter: AWS::Route53GlobalResolver::Converters::IpAddressType

    # The name of the deleted access source.
    member name : ::String, "name"

    # The name of the segment associated with this access source.
    member segment : ::String, "segment"

    define_shape_methods
  end

  class DeleteAccessTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the access token to delete.
    member access_token_id : ::String, "accessTokenId", ignore_serialize: true, required: true, http: {location: :label, wire: "accessTokenId"}

    define_shape_methods
  end

  class DeleteAccessTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the deleted access token.
    member id : ::String, "id", required: true

    # **Required.**
    # The final status of the deleted access token.
    member status : (AWS::Route53GlobalResolver::TokenStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::TokenStatus, required: true

    # **Required.**
    # The date and time when the access token was deleted.
    member deleted_at : ::Time, "deletedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class DeleteCoreNetworkEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the core network endpoint to delete.
    member core_network_endpoint_id : ::String, "coreNetworkEndpointId", ignore_serialize: true, required: true, http: {location: :label, wire: "coreNetworkEndpointId"}

    define_shape_methods
  end

  class DeleteCoreNetworkEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the deleted core network endpoint.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The Amazon Web Services Regions in which the deleted core network
    # endpoint was available.
    member available_regions : ::Array(::String), "availableRegions", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services Cloud WAN
    # core network that was connected to the deleted endpoint.
    member core_network_arn : ::String, "coreNetworkArn", required: true

    # **Required.**
    # The date and time when the core network endpoint was originally
    # created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The ID of the Route 53 Global Resolver that was associated with the
    # deleted core network endpoint.
    member global_resolver_id : ::String, "globalResolverId", required: true

    # **Required.**
    # The unique identifier of the deleted core network endpoint.
    member id : ::String, "id", required: true

    # **Required.**
    # The IP addresses that the deleted core network endpoint used to
    # resolve DNS queries within the Amazon Web Services Cloud WAN core
    # network.
    member ip_addresses : ::Array(AWS::Route53GlobalResolver::CoreNetworkEndpointDnsIpItem), "ipAddresses", required: true

    # **Required.**
    # The final status of the deleted core network endpoint.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    # **Required.**
    # The date and time when the core network endpoint was last updated
    # before deletion.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The name of the deleted core network endpoint.
    member name : ::String, "name"

    define_shape_methods
  end

  class DeleteDNSViewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the DNS view to delete.
    member dns_view_id : ::String, "dnsViewId", ignore_serialize: true, required: true, http: {location: :label, wire: "dnsViewId"}

    define_shape_methods
  end

  class DeleteDNSViewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the deleted DNS view.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the deleted DNS view.
    member arn : ::String, "arn", required: true

    # **Required.**
    # Whether DNSSEC validation was enabled for the deleted DNS view.
    member dnssec_validation : (AWS::Route53GlobalResolver::DnsSecValidationType | ::String), "dnssecValidation", converter: AWS::Route53GlobalResolver::Converters::DnsSecValidationType, required: true

    # **Required.**
    # Whether EDNS Client Subnet injection was enabled for the deleted DNS
    # view.
    member edns_client_subnet : (AWS::Route53GlobalResolver::EdnsClientSubnetType | ::String), "ednsClientSubnet", converter: AWS::Route53GlobalResolver::Converters::EdnsClientSubnetType, required: true

    # **Required.**
    # The firewall rules fail-open behavior that was configured for the
    # deleted DNS view.
    member firewall_rules_fail_open : (AWS::Route53GlobalResolver::FirewallRulesFailOpenType | ::String), "firewallRulesFailOpen", converter: AWS::Route53GlobalResolver::Converters::FirewallRulesFailOpenType, required: true

    # **Required.**
    # The name of the deleted DNS view.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the Route 53 Global Resolver that the deleted DNS view was
    # associated with.
    member global_resolver_id : ::String, "globalResolverId", required: true

    # **Required.**
    # The date and time when the DNS view was originally created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the DNS view was last updated before deletion.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The final status of the deleted DNS view.
    member status : (AWS::Route53GlobalResolver::ProfileResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::ProfileResourceStatus, required: true

    # The unique string that identifies the request and ensures idempotency.
    member client_token : ::String, "clientToken"

    # The description of the deleted DNS view.
    member description : ::String, "description"

    define_shape_methods
  end

  class DeleteFirewallDomainListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the firewall domain list to delete.
    member firewall_domain_list_id : ::String, "firewallDomainListId", ignore_serialize: true, required: true, http: {location: :label, wire: "firewallDomainListId"}

    define_shape_methods
  end

  class DeleteFirewallDomainListResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the deleted firewall domain list.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique identifier of the deleted firewall domain list.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the deleted firewall domain list.
    member name : ::String, "name", required: true

    # **Required.**
    # The final status of the deleted firewall domain list.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    define_shape_methods
  end

  class DeleteFirewallRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the firewall rule to delete.
    member firewall_rule_id : ::String, "firewallRuleId", ignore_serialize: true, required: true, http: {location: :label, wire: "firewallRuleId"}

    define_shape_methods
  end

  class DeleteFirewallRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The action that was configured for the deleted firewall rule.
    member action : (AWS::Route53GlobalResolver::FirewallRuleAction | ::String), "action", converter: AWS::Route53GlobalResolver::Converters::FirewallRuleAction, required: true

    # **Required.**
    # The date and time when the firewall rule was originally created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The unique identifier of the deleted firewall rule.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the deleted firewall rule.
    member name : ::String, "name", required: true

    # **Required.**
    # The priority that was configured for the deleted firewall rule.
    member priority : ::Int64, "priority", required: true

    # **Required.**
    # The ID of the DNS view that was associated with the deleted firewall
    # rule.
    member dns_view_id : ::String, "dnsViewId", required: true

    # **Required.**
    # The final status of the deleted firewall rule.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    # **Required.**
    # The date and time when the firewall rule was last updated before
    # deletion.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The DNS record type that was configured for the deleted firewall
    # rule's custom response.
    member block_override_dns_type : (AWS::Route53GlobalResolver::BlockOverrideDnsQueryType | ::String), "blockOverrideDnsType", converter: AWS::Route53GlobalResolver::Converters::BlockOverrideDnsQueryType

    # The custom domain that was configured for the deleted firewall rule's
    # BLOCK response.
    member block_override_domain : ::String, "blockOverrideDomain"

    # The TTL value that was configured for the deleted firewall rule's
    # custom response.
    member block_override_ttl : ::Int32, "blockOverrideTtl"

    # The block response type that was configured for the deleted firewall
    # rule.
    member block_response : (AWS::Route53GlobalResolver::FirewallBlockResponse | ::String), "blockResponse", converter: AWS::Route53GlobalResolver::Converters::FirewallBlockResponse

    # The confidence threshold that was configured for the deleted firewall
    # rule's advanced threat detection.
    member confidence_threshold : (AWS::Route53GlobalResolver::ConfidenceThreshold | ::String), "confidenceThreshold", converter: AWS::Route53GlobalResolver::Converters::ConfidenceThreshold

    # The description of the deleted firewall rule.
    member description : ::String, "description"

    # Whether advanced DNS threat protection was enabled for the deleted
    # firewall rule.
    member dns_advanced_protection : (AWS::Route53GlobalResolver::DnsAdvancedProtection | ::String), "dnsAdvancedProtection", converter: AWS::Route53GlobalResolver::Converters::DnsAdvancedProtection

    # The ID of the firewall domain list that was associated with the
    # deleted firewall rule.
    member firewall_domain_list_id : ::String, "firewallDomainListId"

    # The DNS query type that the deleted firewall rule was configured to
    # match.
    member query_type : ::String, "queryType"

    define_shape_methods
  end

  class DeleteGlobalResolverRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Route 53 Global Resolver to delete.
    member global_resolver_id : ::String, "globalResolverId", ignore_serialize: true, required: true, http: {location: :label, wire: "globalResolverId"}

    define_shape_methods
  end

  class DeleteGlobalResolverResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the deleted Route 53 Global Resolver.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the deleted Route 53 Global
    # Resolver.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique string that identifies the request and ensures idempotency.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The hostname that DNS clients used for TLS certificate validation when
    # connecting to the deleted Route 53 Global Resolver.
    member dns_name : ::String, "dnsName", required: true

    # **Required.**
    # The name of the deleted Route 53 Global Resolver.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Web Services Regions where the deleted Route 53 Global
    # Resolver was deployed and operational.
    member regions : ::Array(::String), "regions", required: true

    # **Required.**
    # The date and time when the Route 53 Global Resolver was originally
    # created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the Route 53 Global Resolver was last updated
    # before deletion.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The final status of the deleted Route 53 Global Resolver.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    # **Required.**
    # The global anycast IPv4 addresses that were associated with the
    # deleted Route 53 Global Resolver.
    member ipv4_addresses : ::Array(::String), "ipv4Addresses", required: true

    # The Amazon Web Services Region where observability data for the
    # deleted Route 53 Global Resolver was stored.
    member observability_region : ::String, "observabilityRegion"

    # The description of the deleted Route 53 Global Resolver.
    member description : ::String, "description"

    # The global anycast IPv6 addresses that were associated with the
    # deleted Route 53 Global Resolver.
    member ipv6_addresses : ::Array(::String), "ipv6Addresses"

    # The IP address type that was configured for the deleted Route 53
    # Global Resolver.
    member ip_address_type : (AWS::Route53GlobalResolver::GlobalResolverIpAddressType | ::String), "ipAddressType", converter: AWS::Route53GlobalResolver::Converters::GlobalResolverIpAddressType

    define_shape_methods
  end

  class DisableDNSViewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the DNS view to disable.
    member dns_view_id : ::String, "dnsViewId", ignore_serialize: true, required: true, http: {location: :label, wire: "dnsViewId"}

    define_shape_methods
  end

  class DisableDNSViewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the disabled DNS view.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the disabled DNS view.
    member arn : ::String, "arn", required: true

    # **Required.**
    # Whether DNSSEC validation is enabled for the disabled DNS view.
    member dnssec_validation : (AWS::Route53GlobalResolver::DnsSecValidationType | ::String), "dnssecValidation", converter: AWS::Route53GlobalResolver::Converters::DnsSecValidationType, required: true

    # **Required.**
    # Whether EDNS Client Subnet injection is enabled for the disabled DNS
    # view.
    member edns_client_subnet : (AWS::Route53GlobalResolver::EdnsClientSubnetType | ::String), "ednsClientSubnet", converter: AWS::Route53GlobalResolver::Converters::EdnsClientSubnetType, required: true

    # **Required.**
    # The firewall rules fail-open behavior configured for the disabled DNS
    # view.
    member firewall_rules_fail_open : (AWS::Route53GlobalResolver::FirewallRulesFailOpenType | ::String), "firewallRulesFailOpen", converter: AWS::Route53GlobalResolver::Converters::FirewallRulesFailOpenType, required: true

    # **Required.**
    # The name of the disabled DNS view.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the Route 53 Global Resolver that the disabled DNS view is
    # associated with.
    member global_resolver_id : ::String, "globalResolverId", required: true

    # **Required.**
    # The date and time when the DNS view was originally created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the DNS view was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The current status of the disabled DNS view.
    member status : (AWS::Route53GlobalResolver::ProfileResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::ProfileResourceStatus, required: true

    # The unique string that identifies the request and ensures idempotency.
    member client_token : ::String, "clientToken"

    # The description of the disabled DNS view.
    member description : ::String, "description"

    define_shape_methods
  end

  class DisassociateHostedZoneRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Route 53 private hosted zone to disassociate.
    member hosted_zone_id : ::String, "hostedZoneId", ignore_serialize: true, required: true, http: {location: :label, wire: "hostedZoneId"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the Route 53 Global Resolver
    # resource to disassociate the hosted zone from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class DisassociateHostedZoneResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the disassociation.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Route 53 Global Resolver
    # resource that the hosted zone was disassociated from.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The ID of the Route 53 private hosted zone that was disassociated.
    member hosted_zone_id : ::String, "hostedZoneId", required: true

    # **Required.**
    # The name of the Route 53 private hosted zone that was disassociated.
    member hosted_zone_name : ::String, "hostedZoneName", required: true

    # **Required.**
    # The name of the association that was removed.
    member name : ::String, "name", required: true

    # **Required.**
    # The date and time when the association was originally created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the association was last updated before
    # disassociation.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The final status of the disassociation.
    member status : (AWS::Route53GlobalResolver::HostedZoneAssociationStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::HostedZoneAssociationStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53GlobalResolver::DnsAdvancedProtection, DnsAdvancedProtection,
    {Dga, "DGA", ""},
    {DnsTunneling, "DNS_TUNNELING", ""},
    {DictionaryDga, "DICTIONARY_DGA", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53GlobalResolver::DnsProtocol, DnsProtocol,
    {Do53, "DO53", ""},
    {Doh, "DOH", ""},
    {Dot, "DOT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53GlobalResolver::DnsSecValidationType, DnsSecValidationType,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53GlobalResolver::EdnsClientSubnetType, EdnsClientSubnetType,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  class EnableDNSViewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the DNS view to enable.
    member dns_view_id : ::String, "dnsViewId", ignore_serialize: true, required: true, http: {location: :label, wire: "dnsViewId"}

    define_shape_methods
  end

  class EnableDNSViewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the enabled DNS view.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the enabled DNS view.
    member arn : ::String, "arn", required: true

    # **Required.**
    # Whether DNSSEC validation is enabled for the enabled DNS view.
    member dnssec_validation : (AWS::Route53GlobalResolver::DnsSecValidationType | ::String), "dnssecValidation", converter: AWS::Route53GlobalResolver::Converters::DnsSecValidationType, required: true

    # **Required.**
    # Whether EDNS Client Subnet injection is enabled for the enabled DNS
    # view.
    member edns_client_subnet : (AWS::Route53GlobalResolver::EdnsClientSubnetType | ::String), "ednsClientSubnet", converter: AWS::Route53GlobalResolver::Converters::EdnsClientSubnetType, required: true

    # **Required.**
    # The firewall rules fail-open behavior configured for the enabled DNS
    # view.
    member firewall_rules_fail_open : (AWS::Route53GlobalResolver::FirewallRulesFailOpenType | ::String), "firewallRulesFailOpen", converter: AWS::Route53GlobalResolver::Converters::FirewallRulesFailOpenType, required: true

    # **Required.**
    # The name of the enabled DNS view.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the Route 53 Global Resolver that the enabled DNS view is
    # associated with.
    member global_resolver_id : ::String, "globalResolverId", required: true

    # **Required.**
    # The date and time when the DNS view was originally created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the DNS view was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The current status of the enabled DNS view.
    member status : (AWS::Route53GlobalResolver::ProfileResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::ProfileResourceStatus, required: true

    # The unique string that identifies the request and ensures idempotency.
    member client_token : ::String, "clientToken"

    # The description of the enabled DNS view.
    member description : ::String, "description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53GlobalResolver::FirewallBlockResponse, FirewallBlockResponse,
    {Nodata, "NODATA", ""},
    {Nxdomain, "NXDOMAIN", ""},
    {Override, "OVERRIDE", ""},
  )

  # Summary information about a firewall domain list.
  class FirewallDomainListsItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the firewall domain list.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the global resolver that the firewall domain list is
    # associated with.
    member global_resolver_id : ::String, "globalResolverId", required: true

    # **Required.**
    # The date and time when the firewall domain list was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The unique identifier of the firewall domain list.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the firewall domain list.
    member name : ::String, "name", required: true

    # **Required.**
    # The current status of the firewall domain list.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    # **Required.**
    # The date and time when the firewall domain list was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A description of the firewall domain list.
    member description : ::String, "description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53GlobalResolver::FirewallRuleAction, FirewallRuleAction,
    {Allow, "ALLOW", ""},
    {Alert, "ALERT", ""},
    {Block, "BLOCK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53GlobalResolver::FirewallRulesFailOpenType, FirewallRulesFailOpenType,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Summary information about a firewall rule.
  class FirewallRulesItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The action configured for the firewall rule.
    member action : (AWS::Route53GlobalResolver::FirewallRuleAction | ::String), "action", converter: AWS::Route53GlobalResolver::Converters::FirewallRuleAction, required: true

    # **Required.**
    # The date and time when the firewall rule was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The unique identifier of the firewall rule.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the firewall rule.
    member name : ::String, "name", required: true

    # **Required.**
    # The priority of the firewall rule.
    member priority : ::Int64, "priority", required: true

    # **Required.**
    # The ID of the DNS view associated with the firewall rule.
    member dns_view_id : ::String, "dnsViewId", required: true

    # **Required.**
    # The current status of the firewall rule.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    # **Required.**
    # The date and time when the firewall rule was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The DNS record type configured for the firewall rule's custom
    # response.
    member block_override_dns_type : (AWS::Route53GlobalResolver::BlockOverrideDnsQueryType | ::String), "blockOverrideDnsType", converter: AWS::Route53GlobalResolver::Converters::BlockOverrideDnsQueryType

    # The custom domain name configured for the firewall rule's BLOCK
    # response.
    member block_override_domain : ::String, "blockOverrideDomain"

    # The TTL value configured for the firewall rule's custom response.
    member block_override_ttl : ::Int32, "blockOverrideTtl"

    # The type of block response configured for the firewall rule.
    member block_response : (AWS::Route53GlobalResolver::FirewallBlockResponse | ::String), "blockResponse", converter: AWS::Route53GlobalResolver::Converters::FirewallBlockResponse

    # The confidence threshold configured for the firewall rule's advanced
    # threat detection.
    member confidence_threshold : (AWS::Route53GlobalResolver::ConfidenceThreshold | ::String), "confidenceThreshold", converter: AWS::Route53GlobalResolver::Converters::ConfidenceThreshold

    # The description of the firewall rule.
    member description : ::String, "description"

    # Whether advanced DNS threat protection is enabled for the firewall
    # rule.
    member dns_advanced_protection : (AWS::Route53GlobalResolver::DnsAdvancedProtection | ::String), "dnsAdvancedProtection", converter: AWS::Route53GlobalResolver::Converters::DnsAdvancedProtection

    # The ID of the firewall domain list associated with the firewall rule.
    member firewall_domain_list_id : ::String, "firewallDomainListId"

    # The DNS query type that the firewall rule matches.
    member query_type : ::String, "queryType"

    define_shape_methods
  end

  class GetAccessSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the access source to retrieve.
    member access_source_id : ::String, "accessSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "accessSourceId"}

    define_shape_methods
  end

  class GetAccessSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the access source.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time and date the rule was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # ID for the rule.
    member id : ::String, "id", required: true

    # **Required.**
    # ID for the DNS view that the rule is associated to.
    member dns_view_id : ::String, "dnsViewId", required: true

    # **Required.**
    # The protocol determines how data is transmitted to a Global Resolver
    # instance.
    member protocol : (AWS::Route53GlobalResolver::DnsProtocol | ::String), "protocol", converter: AWS::Route53GlobalResolver::Converters::DnsProtocol, required: true

    # **Required.**
    # Information about the status of the rule.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    # **Required.**
    # The time and date the access source was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The IP range for the rule's parameters in CIDR notation.
    member cidr : ::String, "cidr", default: ""

    # The ID of the core network endpoint associated with this access
    # source.
    member core_network_endpoint_id : ::String, "coreNetworkEndpointId"

    # The IP address type.
    member ip_address_type : (AWS::Route53GlobalResolver::IpAddressType | ::String), "ipAddressType", default: AWS::Route53GlobalResolver::IpAddressType::None, converter: AWS::Route53GlobalResolver::Converters::IpAddressType

    # Name for the access source.
    member name : ::String, "name"

    # The name of the segment associated with this access source.
    member segment : ::String, "segment"

    define_shape_methods
  end

  class GetAccessTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the token.
    member access_token_id : ::String, "accessTokenId", ignore_serialize: true, required: true, http: {location: :label, wire: "accessTokenId"}

    define_shape_methods
  end

  class GetAccessTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID of the token.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the token.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time and date the token was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # ID of the DNS view the token is associated to.
    member dns_view_id : ::String, "dnsViewId", required: true

    # **Required.**
    # The token's expiration time and date.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # ID of the Global Resolver.
    member global_resolver_id : ::String, "globalResolverId", required: true

    # **Required.**
    # The operational status of the token.
    member status : (AWS::Route53GlobalResolver::TokenStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::TokenStatus, required: true

    # **Required.**
    # The time and date the token was created.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The value of the token.
    member value : ::String, "value", required: true

    # A unique, case-sensitive identifier to ensure idempotency. This means
    # that making the same request multiple times with the same
    # `clientToken` has the same result every time.
    member client_token : ::String, "clientToken"

    # Name of the token.
    member name : ::String, "name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", dns_view_id="
      @dns_view_id.inspect(io)
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ", global_resolver_id="
      @global_resolver_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ">"
    end
  end

  class GetCoreNetworkEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the core network endpoint to retrieve
    # information about.
    member core_network_endpoint_id : ::String, "coreNetworkEndpointId", ignore_serialize: true, required: true, http: {location: :label, wire: "coreNetworkEndpointId"}

    define_shape_methods
  end

  class GetCoreNetworkEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the core network endpoint.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The Amazon Web Services Regions in which the core network endpoint is
    # available.
    member available_regions : ::Array(::String), "availableRegions", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services Cloud WAN
    # core network connected to the endpoint.
    member core_network_arn : ::String, "coreNetworkArn", required: true

    # **Required.**
    # The date and time when the core network endpoint was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The ID of the Route 53 Global Resolver associated with the core
    # network endpoint.
    member global_resolver_id : ::String, "globalResolverId", required: true

    # **Required.**
    # The unique identifier of the core network endpoint.
    member id : ::String, "id", required: true

    # **Required.**
    # The IP addresses that the core network endpoint uses to resolve DNS
    # queries within the Amazon Web Services Cloud WAN core network.
    member ip_addresses : ::Array(AWS::Route53GlobalResolver::CoreNetworkEndpointDnsIpItem), "ipAddresses", required: true

    # **Required.**
    # The current status of the core network endpoint.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    # **Required.**
    # The date and time when the core network endpoint was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The name of the core network endpoint.
    member name : ::String, "name"

    define_shape_methods
  end

  class GetDNSViewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the DNS view to retrieve information about.
    member dns_view_id : ::String, "dnsViewId", ignore_serialize: true, required: true, http: {location: :label, wire: "dnsViewId"}

    define_shape_methods
  end

  class GetDNSViewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID of the DNS view.
    member id : ::String, "id", required: true

    # **Required.**
    # Amazon Resource Name (ARN) of the DNS view.
    member arn : ::String, "arn", required: true

    # **Required.**
    # Specifies whether DNSSEC is enabled or disabled for the DNS view.
    member dnssec_validation : (AWS::Route53GlobalResolver::DnsSecValidationType | ::String), "dnssecValidation", converter: AWS::Route53GlobalResolver::Converters::DnsSecValidationType, required: true

    # **Required.**
    # Specifies whether edns0 client subnet is enabled.
    member edns_client_subnet : (AWS::Route53GlobalResolver::EdnsClientSubnetType | ::String), "ednsClientSubnet", converter: AWS::Route53GlobalResolver::Converters::EdnsClientSubnetType, required: true

    # **Required.**
    # Specifies the DNS Firewall failure mode configuration. When enabled,
    # the DNS Firewall allows DNS queries to proceed if it's unable to
    # properly evaluate them. When disabled, the DNS Firewall blocks DNS
    # queries it's unable to evaluate.
    member firewall_rules_fail_open : (AWS::Route53GlobalResolver::FirewallRulesFailOpenType | ::String), "firewallRulesFailOpen", converter: AWS::Route53GlobalResolver::Converters::FirewallRulesFailOpenType, required: true

    # **Required.**
    # Name of the DNS view.
    member name : ::String, "name", required: true

    # **Required.**
    # ID of the Global Resolver the DNS view is associated to.
    member global_resolver_id : ::String, "globalResolverId", required: true

    # **Required.**
    # The time and date the DNS view was creates on.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time and date the DNS view was updated on.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Operational status of the DNS view.
    member status : (AWS::Route53GlobalResolver::ProfileResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::ProfileResourceStatus, required: true

    # A unique, case-sensitive identifier to ensure idempotency. This means
    # that making the same request multiple times with the same
    # `clientToken` has the same result every time.
    member client_token : ::String, "clientToken"

    # Description of the DNS view.
    member description : ::String, "description"

    define_shape_methods
  end

  class GetFirewallDomainListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the domain list.
    member firewall_domain_list_id : ::String, "firewallDomainListId", ignore_serialize: true, required: true, http: {location: :label, wire: "firewallDomainListId"}

    define_shape_methods
  end

  class GetFirewallDomainListResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the domain list.
    member arn : ::String, "arn", required: true

    # **Required.**
    # ID of the Global Resolver that the domain list is associated to.
    member global_resolver_id : ::String, "globalResolverId", required: true

    # **Required.**
    # The time and date the domain list was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Number of domains in the domain list.
    member domain_count : ::Int32, "domainCount", required: true

    # **Required.**
    # ID of the domain list.
    member id : ::String, "id", required: true

    # **Required.**
    # Name of the domain list.
    member name : ::String, "name", required: true

    # **Required.**
    # Operational status of the domain list.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    # **Required.**
    # The date and time the domain list was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A unique, case-sensitive identifier to ensure idempotency. This means
    # that making the same request multiple times with the same
    # `clientToken` has the same result every time.
    member client_token : ::String, "clientToken"

    # The description of the domain list.
    member description : ::String, "description"

    # Additional information about the status of the domain list.
    member status_message : ::String, "statusMessage"

    define_shape_methods
  end

  class GetFirewallRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the DNS Firewall rule.
    member firewall_rule_id : ::String, "firewallRuleId", ignore_serialize: true, required: true, http: {location: :label, wire: "firewallRuleId"}

    define_shape_methods
  end

  class GetFirewallRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The action that DNS Firewall should take on a DNS query when it
    # matches one of the domains in the rule's domain list, or a threat in a
    # DNS Firewall Advanced rule.
    member action : (AWS::Route53GlobalResolver::FirewallRuleAction | ::String), "action", converter: AWS::Route53GlobalResolver::Converters::FirewallRuleAction, required: true

    # **Required.**
    # The time and date the DNS Firewall rule was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # ID of the DNS Firewall rule.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the DNS Firewall rule.
    member name : ::String, "name", required: true

    # **Required.**
    # The setting that determines the processing order of the rule in the
    # rule group. DNS Firewall processes the rules in a rule group by order
    # of priority, starting from the lowest setting.
    member priority : ::Int64, "priority", required: true

    # **Required.**
    # The DNS view ID the DNS Firewall is associated with.
    member dns_view_id : ::String, "dnsViewId", required: true

    # **Required.**
    # The operational status of the DNS Firewall rule.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    # **Required.**
    # The date and time the DNS Firewall rule was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The DNS record's type. This determines the format of the record value
    # that you provided in `BlockOverrideDomain`. Used for the rule action
    # `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    member block_override_dns_type : (AWS::Route53GlobalResolver::BlockOverrideDnsQueryType | ::String), "blockOverrideDnsType", converter: AWS::Route53GlobalResolver::Converters::BlockOverrideDnsQueryType

    # The custom DNS record to send back in response to the query. Used for
    # the rule action `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    member block_override_domain : ::String, "blockOverrideDomain"

    # The recommended amount of time, in seconds, for the DNS resolver or
    # web browser to cache the provided override record. Used for the rule
    # action `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    member block_override_ttl : ::Int32, "blockOverrideTtl"

    # The way that you want DNS Firewall to block the request. Used for the
    # rule action setting `BLOCK`.
    member block_response : (AWS::Route53GlobalResolver::FirewallBlockResponse | ::String), "blockResponse", converter: AWS::Route53GlobalResolver::Converters::FirewallBlockResponse

    # The confidence threshold for DNS Firewall Advanced. You must provide
    # this value when you create a DNS Firewall Advanced rule.
    member confidence_threshold : (AWS::Route53GlobalResolver::ConfidenceThreshold | ::String), "confidenceThreshold", converter: AWS::Route53GlobalResolver::Converters::ConfidenceThreshold

    # The description of the DNS Firewall rule.
    member description : ::String, "description"

    # The type of the DNS Firewall Advanced rule. Valid values are DGA,
    # DNS_TUNNELING, and DICTIONARY_DGA.
    member dns_advanced_protection : (AWS::Route53GlobalResolver::DnsAdvancedProtection | ::String), "dnsAdvancedProtection", converter: AWS::Route53GlobalResolver::Converters::DnsAdvancedProtection

    # The ID of a DNS Firewall domain list.
    member firewall_domain_list_id : ::String, "firewallDomainListId"

    # The DNS query type you want the rule to evaluate.
    member query_type : ::String, "queryType"

    define_shape_methods
  end

  class GetGlobalResolverRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Route 53 Global Resolver to retrieve information about.
    member global_resolver_id : ::String, "globalResolverId", ignore_serialize: true, required: true, http: {location: :label, wire: "globalResolverId"}

    define_shape_methods
  end

  class GetGlobalResolverResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Global Resolver.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Global Resolver.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A unique, case-sensitive identifier to ensure idempotency. This means
    # that making the same request multiple times with the same
    # `clientToken` has the same result every time.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The hostname used by the customers' DNS clients for certification
    # validation.
    member dns_name : ::String, "dnsName", required: true

    # **Required.**
    # The name of the Global Resolver.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Web Services Regions in which the Global Resolver operate.
    member regions : ::Array(::String), "regions", required: true

    # **Required.**
    # The date and time the Global Resolver was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the Global Resolver was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The operational status of the Global Resolver.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    # **Required.**
    # List of anycast IPv4 addresses associated with the Global Resolver
    # instance.
    member ipv4_addresses : ::Array(::String), "ipv4Addresses", required: true

    # The Amazon Web Services Regions in which the users' Global Resolver
    # query resolution logs will be propagated.
    member observability_region : ::String, "observabilityRegion"

    # The description of the Global Resolver.
    member description : ::String, "description"

    # List of anycast IPv6 addresses associated with the Global Resolver
    # instance. This field is only populated when ipAddressType is
    # DUAL_STACK.
    member ipv6_addresses : ::Array(::String), "ipv6Addresses"

    # The IP address type configured for the Global Resolver.
    member ip_address_type : (AWS::Route53GlobalResolver::GlobalResolverIpAddressType | ::String), "ipAddressType", converter: AWS::Route53GlobalResolver::Converters::GlobalResolverIpAddressType

    # The public IP connectivity configured for the Route 53 Global
    # Resolver. Public IP addresses let DNS clients send queries to the
    # resolver over the internet. Valid values are the following:
    #
    # - `ENABLED_RESERVED` - Public IP connectivity is enabled, and the
    #   global anycast public IP addresses are reserved for the Route 53
    #   Global Resolver.
    # - `DISABLED_RESERVED` - Public IP connectivity is disabled, and the
    #   global anycast public IP addresses remain reserved for the Route 53
    #   Global Resolver.
    # - `DISABLED_RELEASED` - Public IP connectivity is disabled, and the
    #   global anycast public IP addresses are released.
    member public_ip_status : (AWS::Route53GlobalResolver::PublicIpStatus | ::String), "publicIpStatus", converter: AWS::Route53GlobalResolver::Converters::PublicIpStatus

    define_shape_methods
  end

  class GetHostedZoneAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the private hosted zone association.
    member hosted_zone_association_id : ::String, "hostedZoneAssociationId", ignore_serialize: true, required: true, http: {location: :label, wire: "hostedZoneAssociationId"}

    define_shape_methods
  end

  class GetHostedZoneAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID of the private hosted zone association.
    member id : ::String, "id", required: true

    # **Required.**
    # Amazon Resource Name (ARN) of the DNS view the private hosted zone is
    # associated to.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # ID of the hosted zone associated to the DNS view.
    member hosted_zone_id : ::String, "hostedZoneId", required: true

    # **Required.**
    # Name of the domain associated with the private hosted zone.
    member hosted_zone_name : ::String, "hostedZoneName", required: true

    # **Required.**
    # Name of the private hosted zone association.
    member name : ::String, "name", required: true

    # **Required.**
    # The time and date the private hosted zone association was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time and date the private hosted zone association was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The operational status of the private hosted zone association.
    member status : (AWS::Route53GlobalResolver::HostedZoneAssociationStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::HostedZoneAssociationStatus, required: true

    define_shape_methods
  end

  class GetManagedFirewallDomainListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the Managed Domain List.
    member managed_firewall_domain_list_id : ::String, "managedFirewallDomainListId", ignore_serialize: true, required: true, http: {location: :label, wire: "managedFirewallDomainListId"}

    define_shape_methods
  end

  class GetManagedFirewallDomainListResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID of the Managed Domain List.
    member id : ::String, "id", required: true

    # **Required.**
    # Name of the Managed Domain List.
    member name : ::String, "name", required: true

    # **Required.**
    # Type of the managed category. This is either `THREAT` or `CONTENT`.
    member managed_list_type : ::String, "managedListType", required: true

    # Description of the Managed Domain List.
    member description : ::String, "description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53GlobalResolver::GlobalResolverIpAddressType, GlobalResolverIpAddressType,
    {Ipv4, "IPV4", ""},
    {DualStack, "DUAL_STACK", ""},
  )

  # Summary information about a global resolver.
  class GlobalResolversItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the global resolver.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the global resolver.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique string that identifies the request and ensures idempotency.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The DNS name of the global resolver.
    member dns_name : ::String, "dnsName", required: true

    # **Required.**
    # The name of the global resolver.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Web Services Regions where the global resolver is deployed.
    member regions : ::Array(::String), "regions", required: true

    # **Required.**
    # The date and time when the global resolver was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the global resolver was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The current status of the global resolver.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    # **Required.**
    # The IPv4 addresses assigned to the global resolver.
    member ipv4_addresses : ::Array(::String), "ipv4Addresses", required: true

    # The Amazon Web Services Region where observability data is collected
    # for the global resolver.
    member observability_region : ::String, "observabilityRegion"

    # A description of the global resolver.
    member description : ::String, "description"

    # The IPv6 addresses assigned to the global resolver. This field is only
    # populated when ipAddressType is DUAL_STACK.
    member ipv6_addresses : ::Array(::String), "ipv6Addresses"

    # The IP address type configured for the global resolver.
    member ip_address_type : (AWS::Route53GlobalResolver::GlobalResolverIpAddressType | ::String), "ipAddressType", converter: AWS::Route53GlobalResolver::Converters::GlobalResolverIpAddressType

    # The public IP connectivity configured for the Route 53 Global
    # Resolver. Public IP addresses let DNS clients send queries to the
    # resolver over the internet. Valid values are the following:
    #
    # - `ENABLED_RESERVED` - Public IP connectivity is enabled, and the
    #   global anycast public IP addresses are reserved for the Route 53
    #   Global Resolver.
    # - `DISABLED_RESERVED` - Public IP connectivity is disabled, and the
    #   global anycast public IP addresses remain reserved for the Route 53
    #   Global Resolver.
    # - `DISABLED_RELEASED` - Public IP connectivity is disabled, and the
    #   global anycast public IP addresses are released.
    member public_ip_status : (AWS::Route53GlobalResolver::PublicIpStatus | ::String), "publicIpStatus", converter: AWS::Route53GlobalResolver::Converters::PublicIpStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53GlobalResolver::HostedZoneAssociationStatus, HostedZoneAssociationStatus,
    {Creating, "CREATING", ""},
    {Operational, "OPERATIONAL", ""},
    {Deleting, "DELETING", ""},
  )

  # Summary information about a hosted zone association.
  class HostedZoneAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the hosted zone association.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource associated with the
    # hosted zone.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The ID of the hosted zone.
    member hosted_zone_id : ::String, "hostedZoneId", required: true

    # **Required.**
    # The name of the hosted zone.
    member hosted_zone_name : ::String, "hostedZoneName", required: true

    # **Required.**
    # The name of the hosted zone association.
    member name : ::String, "name", required: true

    # **Required.**
    # The date and time when the hosted zone association was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the hosted zone association was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The current status of the hosted zone association.
    member status : (AWS::Route53GlobalResolver::HostedZoneAssociationStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::HostedZoneAssociationStatus, required: true

    define_shape_methods
  end

  class ImportFirewallDomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The fully qualified URL of the file in Amazon S3 that contains the
    # list of domains to import. The file should contain one domain per
    # line.
    member domain_file_url : ::String, "domainFileUrl", required: true

    # **Required.**
    # ID of the DNS Firewall domain list that you want to import the domain
    # list to.
    member firewall_domain_list_id : ::String, "firewallDomainListId", ignore_serialize: true, required: true, http: {location: :label, wire: "firewallDomainListId"}

    # **Required.**
    # This value is `REPLACE`, and it updates the domain list to match the
    # list of domains in the imported file.
    member operation : ::String, "operation", required: true

    define_shape_methods
  end

  class ImportFirewallDomainsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID of the DNS Firewall domain list that you imported the domain list
    # to.
    member id : ::String, "id", required: true

    # **Required.**
    # Name of the DNS Firewall domain list.
    member name : ::String, "name", required: true

    # **Required.**
    # Operational status of the DNS Firewall domain list.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # Number of seconds in which the caller can retry the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # An internal server error occurred. Try again later.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53GlobalResolver::IpAddressType, IpAddressType,
    {Ipv4, "IPV4", ""},
    {Ipv6, "IPV6", ""},
    {None, "NONE", ""},
  )

  class ListAccessSourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to retrieve in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "max_results"}

    # A pagination token used for large sets of results that can't be
    # returned in a single response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next_token"}

    # Values to filter the results.
    member filters : ::Hash(::String, ::Array(::String)), "filters", ignore_serialize: true, http: {location: :query_params, list_values: true}

    define_shape_methods
  end

  class ListAccessSourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array containing information about the access sources, such as the
    # ID and CIDR.
    member access_sources : ::Array(AWS::Route53GlobalResolver::AccessSourcesItem), "accessSources", required: true

    # A pagination token used for large sets of results that can't be
    # returned in a single response. Provide this token in the next call to
    # get the results not returned in this call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAccessTokensRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to retrieve in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "max_results"}

    # A pagination token used for large sets of results that can't be
    # returned in a single response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next_token"}

    # **Required.**
    # The ID of the DNS view to list the tokens for.
    member dns_view_id : ::String, "dnsViewId", ignore_serialize: true, required: true, http: {location: :label, wire: "dnsViewId"}

    # Filtering parameters.
    member filters : ::Hash(::String, ::Array(::String)), "filters", ignore_serialize: true, http: {location: :query_params, list_values: true}

    define_shape_methods
  end

  class ListAccessTokensResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A pagination token used for large sets of results that can't be
    # returned in a single response. Provide this token in the next call to
    # get the results not returned in this call.
    member next_token : ::String, "nextToken"

    # List of the tokens.
    member access_tokens : ::Array(AWS::Route53GlobalResolver::AccessTokenItem), "accessTokens"

    define_shape_methods
  end

  class ListCoreNetworkEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to retrieve in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "max_results"}

    # A pagination token used for large sets of results that can't be
    # returned in a single response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next_token"}

    # Values to filter the results.
    member filters : ::Hash(::String, ::Array(::String)), "filters", ignore_serialize: true, http: {location: :query_params, list_values: true}

    define_shape_methods
  end

  class ListCoreNetworkEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of information about the core network endpoints.
    member core_network_endpoints : ::Array(AWS::Route53GlobalResolver::CoreNetworkEndpointsItem), "coreNetworkEndpoints", required: true

    # A pagination token used for large sets of results that can't be
    # returned in a single response. Provide this token in the next call to
    # get the results not returned in this call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDNSViewsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to retrieve in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "max_results"}

    # A pagination token used for large sets of results that can't be
    # returned in a single response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next_token"}

    # **Required.**
    # The Global Resolver ID.
    member global_resolver_id : ::String, "globalResolverId", ignore_serialize: true, required: true, http: {location: :label, wire: "globalResolverId"}

    define_shape_methods
  end

  class ListDNSViewsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of information about the DNS views, such as whether DNSSEC is
    # enabled and the creation time.
    member dns_views : ::Array(AWS::Route53GlobalResolver::DNSViewSummary), "dnsViews", required: true

    # A pagination token used for large sets of results that can't be
    # returned in a single response. Provide this token in the next call to
    # get the results not returned in this call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFirewallDomainListsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to retrieve in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "max_results"}

    # A pagination token used for large sets of results that can't be
    # returned in a single response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next_token"}

    # The ID of the Global Resolver that contains the DNS view the domain
    # lists are associated to.
    member global_resolver_id : ::String, "globalResolverId", ignore_serialize: true, http: {location: :query, wire: "global_resolver_id"}

    define_shape_methods
  end

  class ListFirewallDomainListsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of the DNS Firewall domain lists.
    member firewall_domain_lists : ::Array(AWS::Route53GlobalResolver::FirewallDomainListsItem), "firewallDomainLists", required: true

    # A pagination token used for large sets of results that can't be
    # returned in a single response. Provide this token in the next call to
    # get the results not returned in this call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFirewallDomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to retrieve in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "max_results"}

    # A pagination token used for large sets of results that can't be
    # returned in a single response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next_token"}

    # **Required.**
    # ID of the DNS Firewall domain list.
    member firewall_domain_list_id : ::String, "firewallDomainListId", ignore_serialize: true, required: true, http: {location: :label, wire: "firewallDomainListId"}

    define_shape_methods
  end

  class ListFirewallDomainsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of domains in the specified domain list.
    member domains : ::Array(::String), "domains", required: true

    # A pagination token used for large sets of results that can't be
    # returned in a single response. Provide this token in the next call to
    # get the results not returned in this call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFirewallRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to retrieve in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "max_results"}

    # A pagination token used for large sets of results that can't be
    # returned in a single response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next_token"}

    # **Required.**
    # ID of the DNS view.
    member dns_view_id : ::String, "dnsViewId", ignore_serialize: true, required: true, http: {location: :query, wire: "dnsview_id"}

    # Values to filter the results.
    member filters : ::Hash(::String, ::Array(::String)), "filters", ignore_serialize: true, http: {location: :query_params, list_values: true}

    define_shape_methods
  end

  class ListFirewallRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of the firewall rules and information about them.
    member firewall_rules : ::Array(AWS::Route53GlobalResolver::FirewallRulesItem), "firewallRules", required: true

    # A pagination token used for large sets of results that can't be
    # returned in a single response. Provide this token in the next call to
    # get the results not returned in this call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListGlobalResolversRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of Route 53 Global Resolver instances to return in
    # the response. Valid range is 1-100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "max_results"}

    # The token for the next page of results. This value is returned in the
    # response if there are more results to retrieve.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next_token"}

    define_shape_methods
  end

  class ListGlobalResolversResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Paginated list of Global Resolvers.
    member global_resolvers : ::Array(AWS::Route53GlobalResolver::GlobalResolversItem), "globalResolvers", required: true

    # A pagination token used for large sets of results that can't be
    # returned in a single response. Provide this token in the next call to
    # get the results not returned in this call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListHostedZoneAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to retrieve in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "max_results"}

    # A pagination token used for large sets of results that can't be
    # returned in a single response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next_token"}

    # The Amazon Resource Name (ARN) of the DNS view to list hosted zone
    # associations for. This parameter is optional; if you omit it, all
    # hosted zone associations in your Amazon Web Services account are
    # returned.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, http: {location: :query, wire: "resourceArn"}

    define_shape_methods
  end

  class ListHostedZoneAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of the private hosted zone associations.
    member hosted_zone_associations : ::Array(AWS::Route53GlobalResolver::HostedZoneAssociationSummary), "hostedZoneAssociations", required: true

    # A pagination token used for large sets of results that can't be
    # returned in a single response. Provide this token in the next call to
    # get the results not returned in this call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListManagedFirewallDomainListsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to retrieve in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "max_results"}

    # A pagination token used for large sets of results that can't be
    # returned in a single response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next_token"}

    # **Required.**
    # The category of the Manage DNS list either `THREAT` or `CONTENT`.
    member managed_firewall_domain_list_type : ::String, "managedFirewallDomainListType", ignore_serialize: true, required: true, http: {location: :label, wire: "managedFirewallDomainListType"}

    define_shape_methods
  end

  class ListManagedFirewallDomainListsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of the Managed Domain Lists.
    member managed_firewall_domain_lists : ::Array(AWS::Route53GlobalResolver::ManagedFirewallDomainListsItem), "managedFirewallDomainLists", required: true

    # A pagination token used for large sets of results that can't be
    # returned in a single response. Provide this token in the next call to
    # get the results not returned in this call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSharedDNSViewsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to retrieve in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "max_results"}

    # A pagination token used for large sets of results that can't be
    # returned in a single response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next_token"}

    define_shape_methods
  end

  class ListSharedDNSViewsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of information about the DNS views shared with your Amazon
    # Web Services account, including the Amazon Web Services account that
    # owns each DNS view.
    member dns_views : ::Array(AWS::Route53GlobalResolver::SharedDNSViewSummary), "dnsViews", required: true

    # A pagination token used for large sets of results that can't be
    # returned in a single response. Provide this token in the next call to
    # get the results not returned in this call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) for the resource.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of user-defined keys and optional values. These tags can be
    # used for categorization and organization.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Summary information about a managed firewall domain list.
  class ManagedFirewallDomainListsItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the managed firewall domain list.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the managed firewall domain list.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the managed firewall domain list.
    member managed_list_type : ::String, "managedListType", required: true

    # A description of the managed firewall domain list.
    member description : ::String, "description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53GlobalResolver::ProfileResourceStatus, ProfileResourceStatus,
    {Creating, "CREATING", ""},
    {Operational, "OPERATIONAL", ""},
    {Updating, "UPDATING", ""},
    {Enabling, "ENABLING", ""},
    {Disabling, "DISABLING", ""},
    {Disabled, "DISABLED", ""},
    {Deleting, "DELETING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53GlobalResolver::PublicIpStatus, PublicIpStatus,
    {EnabledReserved, "ENABLED_RESERVED", ""},
    {DisabledReserved, "DISABLED_RESERVED", ""},
    {DisabledReleased, "DISABLED_RELEASED", ""},
  )

  # Indicates the scope of Amazon Web Services Regions that a DNS IP address
  # of a core network endpoint applies to. Valid values are the following:
  #
  # - `ALL` - The IP address applies to all Amazon Web Services Regions in
  #   which the core network endpoint is available.
  # - `REGIONAL` - The IP address applies only to the specific Amazon Web
  #   Services Regions that you identify in the `regions` field.
  ::AWS::Core.define_aws_enum(::AWS::Route53GlobalResolver::RegionScopeType, RegionScopeType,
    {All, "ALL", "The IP address applies to all Amazon Web Services Regions in which the\ncore network endpoint is available."},
    {Regional, "REGIONAL", "The IP address applies only to the specific Amazon Web Services Regions\nthat you identify in the `regions` field."},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The resource type of the resource referenced in the failed request.
    member resource_type : ::String, "resourceType"

    # The unique ID of the resource referenced in the failed request.
    member resource_id : ::String, "resourceId"

    define_shape_methods
  end

  # The specified resource was not found. Verify the resource ID and try
  # again.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The resource type of the resource referenced in the failed request.
    member resource_type : ::String, "resourceType"

    # The unique ID of the resource referenced in the failed request.
    member resource_id : ::String, "resourceId"

    # The code for the Amazon Web Services service that owns the quota.
    member service_code : ::String, "serviceCode"

    # The quota code recognized by the Amazon Web Services Service Quotas
    # service.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # The request would exceed one or more service quotas. Check your current
  # usage and quotas, then try again.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Summary information about a DNS view that has been shared with your
  # Amazon Web Services account through Amazon Web Services RAM.
  class SharedDNSViewSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the DNS view.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the DNS view.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The unique string that identifies the request and ensures idempotency.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # Whether DNSSEC validation is enabled for the DNS view.
    member dnssec_validation : (AWS::Route53GlobalResolver::DnsSecValidationType | ::String), "dnssecValidation", converter: AWS::Route53GlobalResolver::Converters::DnsSecValidationType, required: true

    # **Required.**
    # Whether EDNS Client Subnet injection is enabled for the DNS view.
    member edns_client_subnet : (AWS::Route53GlobalResolver::EdnsClientSubnetType | ::String), "ednsClientSubnet", converter: AWS::Route53GlobalResolver::Converters::EdnsClientSubnetType, required: true

    # **Required.**
    # Whether firewall rules fail open when they cannot be evaluated.
    member firewall_rules_fail_open : (AWS::Route53GlobalResolver::FirewallRulesFailOpenType | ::String), "firewallRulesFailOpen", converter: AWS::Route53GlobalResolver::Converters::FirewallRulesFailOpenType, required: true

    # **Required.**
    # The name of the DNS view.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the global resolver that the DNS view is associated with.
    member global_resolver_id : ::String, "globalResolverId", required: true

    # **Required.**
    # The date and time when the DNS view was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the DNS view was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The current status of the DNS view.
    member status : (AWS::Route53GlobalResolver::ProfileResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::ProfileResourceStatus, required: true

    # **Required.**
    # The ID of the Amazon Web Services account that owns the DNS view and
    # shared it with your Amazon Web Services account.
    member owner_account_id : ::String, "ownerAccountId", required: true

    # A description of the DNS view.
    member description : ::String, "description"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the resource to be tagged.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # An array of user-defined keys and optional values. These tags can be
    # used for categorization and organization.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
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
    member message : ::String, "message"

    # The code for the Amazon Web Services service that owns the quota.
    member service_code : ::String, "serviceCode"

    # The quota code recognized by the Amazon Web Services Service Quotas
    # service.
    member quota_code : ::String, "quotaCode"

    # Number of seconds in which the caller can retry the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request was throttled due to too many requests. Wait a moment and
  # try again.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53GlobalResolver::TokenStatus, TokenStatus,
    {Creating, "CREATING", ""},
    {Operational, "OPERATIONAL", ""},
    {Deleting, "DELETING", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tag keys associated with the resource.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAccessSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the access source to update.
    member access_source_id : ::String, "accessSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "accessSourceId"}

    # The CIDR block for the access source.
    member cidr : ::String, "cidr"

    # The ID of the DNS view to associate with this access source.
    member dns_view_id : ::String, "dnsViewId"

    # The IP address type for the access source.
    member ip_address_type : (AWS::Route53GlobalResolver::IpAddressType | ::String), "ipAddressType", converter: AWS::Route53GlobalResolver::Converters::IpAddressType

    # The name of the access source.
    member name : ::String, "name"

    # The protocol for the access source.
    member protocol : (AWS::Route53GlobalResolver::DnsProtocol | ::String), "protocol", converter: AWS::Route53GlobalResolver::Converters::DnsProtocol

    define_shape_methods
  end

  class UpdateAccessSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated access source.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The date and time when the access source was originally created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The unique identifier of the updated access source.
    member id : ::String, "id", required: true

    # **Required.**
    # The ID of the DNS view associated with the updated access source.
    member dns_view_id : ::String, "dnsViewId", required: true

    # **Required.**
    # The protocol of the updated access source.
    member protocol : (AWS::Route53GlobalResolver::DnsProtocol | ::String), "protocol", converter: AWS::Route53GlobalResolver::Converters::DnsProtocol, required: true

    # **Required.**
    # The current status of the updated access source.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    # **Required.**
    # The date and time when the access source was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The CIDR block of the updated access source.
    member cidr : ::String, "cidr", default: ""

    # The ID of the core network endpoint associated with this access
    # source.
    member core_network_endpoint_id : ::String, "coreNetworkEndpointId"

    # The IP address type of the updated access source.
    member ip_address_type : (AWS::Route53GlobalResolver::IpAddressType | ::String), "ipAddressType", default: AWS::Route53GlobalResolver::IpAddressType::None, converter: AWS::Route53GlobalResolver::Converters::IpAddressType

    # The name of the updated access source.
    member name : ::String, "name"

    # The name of the segment associated with this access source.
    member segment : ::String, "segment"

    define_shape_methods
  end

  class UpdateAccessTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the token.
    member access_token_id : ::String, "accessTokenId", ignore_serialize: true, required: true, http: {location: :label, wire: "accessTokenId"}

    # **Required.**
    # The new name of the token.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class UpdateAccessTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the token.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the token.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class UpdateCoreNetworkEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the core network endpoint to update.
    member core_network_endpoint_id : ::String, "coreNetworkEndpointId", ignore_serialize: true, required: true, http: {location: :label, wire: "coreNetworkEndpointId"}

    # The name of the core network endpoint.
    member name : ::String, "name"

    # The IP address changes to apply to the core network endpoint. Use this
    # parameter to add or remove the IP addresses that the endpoint uses to
    # resolve DNS queries within the Amazon Web Services Cloud WAN core
    # network.
    member update_ip_addresses : ::Array(AWS::Route53GlobalResolver::UpdateIpAddressEntry), "updateIpAddresses"

    define_shape_methods
  end

  class UpdateCoreNetworkEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated core network endpoint.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The Amazon Web Services Regions in which the updated core network
    # endpoint is available.
    member available_regions : ::Array(::String), "availableRegions", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services Cloud WAN
    # core network connected to the updated endpoint.
    member core_network_arn : ::String, "coreNetworkArn", required: true

    # **Required.**
    # The date and time when the core network endpoint was originally
    # created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The ID of the Route 53 Global Resolver associated with the updated
    # core network endpoint.
    member global_resolver_id : ::String, "globalResolverId", required: true

    # **Required.**
    # The unique identifier of the updated core network endpoint.
    member id : ::String, "id", required: true

    # **Required.**
    # The IP addresses that the updated core network endpoint uses to
    # resolve DNS queries within the Amazon Web Services Cloud WAN core
    # network.
    member ip_addresses : ::Array(AWS::Route53GlobalResolver::CoreNetworkEndpointDnsIpItem), "ipAddresses", required: true

    # **Required.**
    # The current status of the updated core network endpoint.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    # **Required.**
    # The date and time when the core network endpoint was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The name of the updated core network endpoint.
    member name : ::String, "name"

    define_shape_methods
  end

  class UpdateDNSViewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the DNS view to update.
    member dns_view_id : ::String, "dnsViewId", ignore_serialize: true, required: true, http: {location: :label, wire: "dnsViewId"}

    # The name of the DNS view.
    member name : ::String, "name"

    # A description of the DNS view.
    member description : ::String, "description"

    # Whether to enable DNSSEC validation for the DNS view.
    member dnssec_validation : (AWS::Route53GlobalResolver::DnsSecValidationType | ::String), "dnssecValidation", converter: AWS::Route53GlobalResolver::Converters::DnsSecValidationType

    # Whether to enable EDNS Client Subnet injection for the DNS view.
    member edns_client_subnet : (AWS::Route53GlobalResolver::EdnsClientSubnetType | ::String), "ednsClientSubnet", converter: AWS::Route53GlobalResolver::Converters::EdnsClientSubnetType

    # Whether firewall rules should fail open when they cannot be evaluated.
    member firewall_rules_fail_open : (AWS::Route53GlobalResolver::FirewallRulesFailOpenType | ::String), "firewallRulesFailOpen", converter: AWS::Route53GlobalResolver::Converters::FirewallRulesFailOpenType

    define_shape_methods
  end

  class UpdateDNSViewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the updated DNS view.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated DNS view.
    member arn : ::String, "arn", required: true

    # **Required.**
    # Whether DNSSEC validation is enabled for the updated DNS view.
    member dnssec_validation : (AWS::Route53GlobalResolver::DnsSecValidationType | ::String), "dnssecValidation", converter: AWS::Route53GlobalResolver::Converters::DnsSecValidationType, required: true

    # **Required.**
    # Whether EDNS Client Subnet injection is enabled for the updated DNS
    # view.
    member edns_client_subnet : (AWS::Route53GlobalResolver::EdnsClientSubnetType | ::String), "ednsClientSubnet", converter: AWS::Route53GlobalResolver::Converters::EdnsClientSubnetType, required: true

    # **Required.**
    # Whether firewall rules fail open when they cannot be evaluated for the
    # updated DNS view.
    member firewall_rules_fail_open : (AWS::Route53GlobalResolver::FirewallRulesFailOpenType | ::String), "firewallRulesFailOpen", converter: AWS::Route53GlobalResolver::Converters::FirewallRulesFailOpenType, required: true

    # **Required.**
    # The name of the updated DNS view.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the global resolver associated with the updated DNS view.
    member global_resolver_id : ::String, "globalResolverId", required: true

    # **Required.**
    # The date and time when the DNS view was originally created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the DNS view was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The current status of the updated DNS view.
    member status : (AWS::Route53GlobalResolver::ProfileResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::ProfileResourceStatus, required: true

    # The unique string that identifies the request and ensures idempotency.
    member client_token : ::String, "clientToken"

    # The description of the updated DNS view.
    member description : ::String, "description"

    define_shape_methods
  end

  class UpdateFirewallDomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of the domains. You can add up to 1000 domains per request.
    member domains : ::Array(::String), "domains", required: true

    # **Required.**
    # The ID of the DNS Firewall domain list to which you want to add the
    # domains.
    member firewall_domain_list_id : ::String, "firewallDomainListId", ignore_serialize: true, required: true, http: {location: :label, wire: "firewallDomainListId"}

    # **Required.**
    # The operation for updating the domain list. The allowed values are
    # ADD, REMOVE, and REPLACE.
    member operation : ::String, "operation", required: true

    define_shape_methods
  end

  class UpdateFirewallDomainsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the DNS Firewall domain list.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the domain list.
    member name : ::String, "name", required: true

    # **Required.**
    # The operational status of the domain list.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    define_shape_methods
  end

  class UpdateFirewallRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The action that DNS Firewall should take on a DNS query when it
    # matches one of the domains in the rule's domain list, or a threat in a
    # DNS Firewall Advanced rule.
    member action : (AWS::Route53GlobalResolver::FirewallRuleAction | ::String), "action", converter: AWS::Route53GlobalResolver::Converters::FirewallRuleAction

    # The DNS record's type. This determines the format of the record value
    # that you provided in `BlockOverrideDomain`. Used for the rule action
    # `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    member block_override_dns_type : (AWS::Route53GlobalResolver::BlockOverrideDnsQueryType | ::String), "blockOverrideDnsType", converter: AWS::Route53GlobalResolver::Converters::BlockOverrideDnsQueryType

    # The custom DNS record to send back in response to the query. Used for
    # the rule action `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    member block_override_domain : ::String, "blockOverrideDomain"

    # The recommended amount of time, in seconds, for the DNS resolver or
    # web browser to cache the provided override record. Used for the rule
    # action `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    member block_override_ttl : ::Int32, "blockOverrideTtl"

    # The way that you want DNS Firewall to block the request. Used for the
    # rule action setting `BLOCK`.
    member block_response : (AWS::Route53GlobalResolver::FirewallBlockResponse | ::String), "blockResponse", converter: AWS::Route53GlobalResolver::Converters::FirewallBlockResponse

    # **Required.**
    # A unique, case-sensitive identifier to ensure idempotency. This means
    # that making the same request multiple times with the same
    # `clientToken` has the same result every time.
    member client_token : ::String, "clientToken", required: true

    # The confidence threshold for DNS Firewall Advanced. You must provide
    # this value when you create a DNS Firewall Advanced rule.
    member confidence_threshold : (AWS::Route53GlobalResolver::ConfidenceThreshold | ::String), "confidenceThreshold", converter: AWS::Route53GlobalResolver::Converters::ConfidenceThreshold

    # The description for the Firewall rule.
    member description : ::String, "description"

    # The type of the DNS Firewall Advanced rule. Valid values are DGA,
    # DNS_TUNNELING, and DICTIONARY_DGA.
    member dns_advanced_protection : (AWS::Route53GlobalResolver::DnsAdvancedProtection | ::String), "dnsAdvancedProtection", converter: AWS::Route53GlobalResolver::Converters::DnsAdvancedProtection

    # **Required.**
    # The ID of the DNS Firewall rule.
    member firewall_rule_id : ::String, "firewallRuleId", ignore_serialize: true, required: true, http: {location: :label, wire: "firewallRuleId"}

    # The name of the DNS Firewall rule.
    member name : ::String, "name"

    # The setting that determines the processing order of the rule in the
    # rule group. DNS Firewall processes the rules in a rule group by order
    # of priority, starting from the lowest setting.
    member priority : ::Int64, "priority"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateFirewallRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The action that DNS Firewall should take on a DNS query when it
    # matches one of the domains in the rule's domain list, or a threat in a
    # DNS Firewall Advanced rule.
    member action : (AWS::Route53GlobalResolver::FirewallRuleAction | ::String), "action", converter: AWS::Route53GlobalResolver::Converters::FirewallRuleAction, required: true

    # **Required.**
    # The time and date the Firewall rule was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The ID of the Firewall rule.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the Firewall rule.
    member name : ::String, "name", required: true

    # **Required.**
    # The setting that determines the processing order of the rule in the
    # rule group. DNS Firewall processes the rules in a rule group by order
    # of priority, starting from the lowest setting.
    member priority : ::Int64, "priority", required: true

    # **Required.**
    # The ID of the DNS view the Firewall rule is associated with.
    member dns_view_id : ::String, "dnsViewId", required: true

    # **Required.**
    # The operational status of the firewall rule.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    # **Required.**
    # The time and date the rule was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The DNS record's type. This determines the format of the record value
    # that you provided in `BlockOverrideDomain`. Used for the rule action
    # `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    member block_override_dns_type : (AWS::Route53GlobalResolver::BlockOverrideDnsQueryType | ::String), "blockOverrideDnsType", converter: AWS::Route53GlobalResolver::Converters::BlockOverrideDnsQueryType

    # The custom DNS record to send back in response to the query. Used for
    # the rule action `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    member block_override_domain : ::String, "blockOverrideDomain"

    # The recommended amount of time, in seconds, for the DNS resolver or
    # web browser to cache the provided override record. Used for the rule
    # action `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    member block_override_ttl : ::Int32, "blockOverrideTtl"

    # The way that you want DNS Firewall to block the request. Used for the
    # rule action setting `BLOCK`.
    member block_response : (AWS::Route53GlobalResolver::FirewallBlockResponse | ::String), "blockResponse", converter: AWS::Route53GlobalResolver::Converters::FirewallBlockResponse

    # The confidence threshold for DNS Firewall Advanced. You must provide
    # this value when you create a DNS Firewall Advanced rule.
    member confidence_threshold : (AWS::Route53GlobalResolver::ConfidenceThreshold | ::String), "confidenceThreshold", converter: AWS::Route53GlobalResolver::Converters::ConfidenceThreshold

    # The description of the Firewall rule.
    member description : ::String, "description"

    # The type of the DNS Firewall Advanced rule. Valid values are DGA,
    # DNS_TUNNELING, and DICTIONARY_DGA.
    member dns_advanced_protection : (AWS::Route53GlobalResolver::DnsAdvancedProtection | ::String), "dnsAdvancedProtection", converter: AWS::Route53GlobalResolver::Converters::DnsAdvancedProtection

    # The ID of the domain list associated with the Firewall rule.
    member firewall_domain_list_id : ::String, "firewallDomainListId"

    # The DNS query type you want the rule to evaluate.
    member query_type : ::String, "queryType"

    define_shape_methods
  end

  class UpdateGlobalResolverRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Global Resolver.
    member global_resolver_id : ::String, "globalResolverId", ignore_serialize: true, required: true, http: {location: :label, wire: "globalResolverId"}

    # The name of the Global Resolver.
    member name : ::String, "name"

    # The Amazon Web Services Regions in which the users' Global Resolver
    # query resolution logs will be propagated.
    member observability_region : ::String, "observabilityRegion"

    # The description of the Global Resolver.
    member description : ::String, "description"

    # The IP address type for the Global Resolver. Valid values are IPV4 or
    # DUAL_STACK for both IPv4 and IPv6 support.
    member ip_address_type : (AWS::Route53GlobalResolver::GlobalResolverIpAddressType | ::String), "ipAddressType", converter: AWS::Route53GlobalResolver::Converters::GlobalResolverIpAddressType

    # Specifies the public IP connectivity to configure for the Route 53
    # Global Resolver. Public IP addresses let DNS clients send queries to
    # the resolver over the internet. Valid values are the following:
    #
    # - `ENABLED_RESERVED` - Public IP connectivity is enabled, and the
    #   global anycast public IP addresses are reserved for the Route 53
    #   Global Resolver.
    # - `DISABLED_RESERVED` - Public IP connectivity is disabled, and the
    #   global anycast public IP addresses remain reserved for the Route 53
    #   Global Resolver.
    # - `DISABLED_RELEASED` - Public IP connectivity is disabled, and the
    #   global anycast public IP addresses are released.
    member public_ip_status : (AWS::Route53GlobalResolver::PublicIpStatus | ::String), "publicIpStatus", converter: AWS::Route53GlobalResolver::Converters::PublicIpStatus

    # The list of Amazon Web Services Regions where the Global Resolver will
    # operate. The resolver will be distributed across these Regions to
    # provide global availability and low-latency DNS resolution.
    member regions : ::Array(::String), "regions"

    define_shape_methods
  end

  class UpdateGlobalResolverResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Global Resolver.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Global Resolver.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A unique, case-sensitive identifier to ensure idempotency. This means
    # that making the same request multiple times with the same
    # `clientToken` has the same result every time.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The hostname to be used by the customers' DNS clients for
    # certification validation.
    member dns_name : ::String, "dnsName", required: true

    # **Required.**
    # Name of the Global Resolver.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Web Services Regions in which the Global Resolver will
    # operate.
    member regions : ::Array(::String), "regions", required: true

    # **Required.**
    # The time and date the Global Resolverwas created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time and date the Global Resolver was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The operational status of the Global Resolver.
    member status : (AWS::Route53GlobalResolver::CRResourceStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::CRResourceStatus, required: true

    # **Required.**
    # List of anycast IPv4 addresses associated with the Global Resolver
    # instance.
    member ipv4_addresses : ::Array(::String), "ipv4Addresses", required: true

    # The Amazon Web Services Regions in which the users' Global Resolver
    # query resolution logs will be propagated.
    member observability_region : ::String, "observabilityRegion"

    # Description of the Global Resolver.
    member description : ::String, "description"

    # List of anycast IPv6 addresses associated with the updated Global
    # Resolver instance. This field is only populated when ipAddressType is
    # DUAL_STACK.
    member ipv6_addresses : ::Array(::String), "ipv6Addresses"

    # The IP address type configured for the updated Global Resolver.
    member ip_address_type : (AWS::Route53GlobalResolver::GlobalResolverIpAddressType | ::String), "ipAddressType", converter: AWS::Route53GlobalResolver::Converters::GlobalResolverIpAddressType

    # The public IP connectivity configured for the Route 53 Global
    # Resolver. Public IP addresses let DNS clients send queries to the
    # resolver over the internet. Valid values are the following:
    #
    # - `ENABLED_RESERVED` - Public IP connectivity is enabled, and the
    #   global anycast public IP addresses are reserved for the Route 53
    #   Global Resolver.
    # - `DISABLED_RESERVED` - Public IP connectivity is disabled, and the
    #   global anycast public IP addresses remain reserved for the Route 53
    #   Global Resolver.
    # - `DISABLED_RELEASED` - Public IP connectivity is disabled, and the
    #   global anycast public IP addresses are released.
    member public_ip_status : (AWS::Route53GlobalResolver::PublicIpStatus | ::String), "publicIpStatus", converter: AWS::Route53GlobalResolver::Converters::PublicIpStatus

    define_shape_methods
  end

  class UpdateHostedZoneAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the private hosted zone association.
    member hosted_zone_association_id : ::String, "hostedZoneAssociationId", ignore_serialize: true, required: true, http: {location: :label, wire: "hostedZoneAssociationId"}

    # The name you want to update the hosted zone association to.
    member name : ::String, "name"

    define_shape_methods
  end

  class UpdateHostedZoneAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the private hosted zone association.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the private hosted zone association.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The ID of the private hosted zone.
    member hosted_zone_id : ::String, "hostedZoneId", required: true

    # **Required.**
    # The name of the domain associated with the private hosted zone.
    member hosted_zone_name : ::String, "hostedZoneName", required: true

    # **Required.**
    # The name of the private hosted zone association.
    member name : ::String, "name", required: true

    # **Required.**
    # The time and date the private hosted zone association was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time and date the private hosted zone association was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The operational status of the private hosted zone association.
    member status : (AWS::Route53GlobalResolver::HostedZoneAssociationStatus | ::String), "status", converter: AWS::Route53GlobalResolver::Converters::HostedZoneAssociationStatus, required: true

    define_shape_methods
  end

  # A single change to apply to the DNS IP addresses of a core network
  # endpoint when you update it. Each entry specifies the operation to
  # perform and the IP address details that the operation acts on.
  class UpdateIpAddressEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The operation to perform on the IP address. Valid values are `ADD`,
    # `REMOVE`, and `UPDATE`.
    member operation : (AWS::Route53GlobalResolver::UpdateIpAddressOperation | ::String), "operation", converter: AWS::Route53GlobalResolver::Converters::UpdateIpAddressOperation, required: true

    # The IPv4 address that the operation acts on.
    member ipv4_address : ::String, "ipv4Address"

    # The IPv6 address that the operation acts on.
    member ipv6_address : ::String, "ipv6Address"

    # The DNS label associated with the IP address.
    member dns_label : ::String, "dnsLabel"

    # Indicates whether the IP address applies to all Amazon Web Services
    # Regions or only to the specific Regions that you identify. When the
    # value is `REGIONAL`, the Regions are listed in the `regions` field.
    member region_scope : (AWS::Route53GlobalResolver::RegionScopeType | ::String), "regionScope", converter: AWS::Route53GlobalResolver::Converters::RegionScopeType

    # The Amazon Web Services Regions in which the IP address applies when
    # the region scope is `REGIONAL`.
    member regions : ::Array(::String), "regions"

    define_shape_methods
  end

  # The type of change to apply to a DNS IP address of a core network
  # endpoint during an update. Valid values are the following:
  #
  # - `ADD` - Adds a new DNS IP address to the core network endpoint.
  # - `REMOVE` - Removes an existing DNS IP address from the core network
  #   endpoint.
  # - `UPDATE` - Updates the configuration of an existing DNS IP address on
  #   the core network endpoint.
  ::AWS::Core.define_aws_enum(::AWS::Route53GlobalResolver::UpdateIpAddressOperation, UpdateIpAddressOperation,
    {Add, "ADD", "Adds a new DNS IP address to the core network endpoint."},
    {Remove, "REMOVE", "Removes an existing DNS IP address from the core network endpoint."},
    {Update, "UPDATE", "Updates the configuration of an existing DNS IP address on the core\nnetwork endpoint."},
  )

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # Reason the request failed validation.
    member reason : (AWS::Route53GlobalResolver::ValidationExceptionReason | ::String), "reason", converter: AWS::Route53GlobalResolver::Converters::ValidationExceptionReason

    # The list of fields that aren't valid.
    member field_list : ::Array(AWS::Route53GlobalResolver::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input parameters are invalid. Check the parameter values and try
  # again.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Information about a field that failed validation.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field that failed validation.
    member name : ::String, "name", required: true

    # **Required.**
    # The validation error message for the field.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53GlobalResolver::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "UNKNOWN_OPERATION", ""},
    {CannotParse, "CANNOT_PARSE", ""},
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", ""},
    {Other, "OTHER", ""},
  )
end
