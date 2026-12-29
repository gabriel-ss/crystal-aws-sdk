require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Route53Resolver
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("Route53Resolver", "route53resolver", "1.1", config, sdk_id: "Route53Resolver")
    end

    # Associates a FirewallRuleGroup with a VPC, to provide DNS filtering
    # for the VPC.
    #
    # If the rule group contains any rule configured with the
    # `PartnerThreatProtection` rule type, the calling account must hold an
    # active Amazon Web Services Marketplace subscription to the named
    # partner. If the subscription is missing, the association request is
    # rejected.
    json_operation associate_firewall_rule_group, "AssociateFirewallRuleGroup", ::AWS::Route53Resolver::AssociateFirewallRuleGroupRequest, ::AWS::Route53Resolver::AssociateFirewallRuleGroupResponse,
      errors: [AccessDeniedException, ConflictException, InternalServiceErrorException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Adds IP addresses to an inbound or an outbound Resolver endpoint. If
    # you want to add more than one IP address, 			submit one
    # `AssociateResolverEndpointIpAddress` request for each IP address.
    #
    # To remove an IP address from an endpoint, see
    # 			[DisassociateResolverEndpointIpAddress](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_DisassociateResolverEndpointIpAddress.html).
    json_operation associate_resolver_endpoint_ip_address, "AssociateResolverEndpointIpAddress", ::AWS::Route53Resolver::AssociateResolverEndpointIpAddressRequest, ::AWS::Route53Resolver::AssociateResolverEndpointIpAddressResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Associates an Amazon VPC with a specified query logging configuration.
    # Route 53 Resolver logs DNS queries that originate in all of the Amazon
    # VPCs 			that are associated with a specified query logging
    # configuration. To associate more than one VPC with a configuration,
    # submit one `AssociateResolverQueryLogConfig` 			request for each VPC.
    #
    # **Note:**
    #
    # The VPCs that you associate with a query logging configuration must be
    # in the same Region as the configuration.
    #
    # To remove a VPC from a query logging configuration, see
    # 			[DisassociateResolverQueryLogConfig](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_DisassociateResolverQueryLogConfig.html).
    json_operation associate_resolver_query_log_config, "AssociateResolverQueryLogConfig", ::AWS::Route53Resolver::AssociateResolverQueryLogConfigRequest, ::AWS::Route53Resolver::AssociateResolverQueryLogConfigResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Associates a Resolver rule with a VPC. When you associate a rule with
    # a VPC, Resolver forwards all DNS queries 			for the domain name that
    # is specified in the rule and that originate in the VPC. The queries
    # are forwarded to the 			IP addresses for the DNS resolvers that are
    # specified in the rule. For more information about rules, see
    # 			[CreateResolverRule](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_CreateResolverRule.html).
    json_operation associate_resolver_rule, "AssociateResolverRule", ::AWS::Route53Resolver::AssociateResolverRuleRequest, ::AWS::Route53Resolver::AssociateResolverRuleResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Creates multiple DNS Firewall rules in the specified rule group.
    json_operation batch_create_firewall_rule, "BatchCreateFirewallRule", ::AWS::Route53Resolver::BatchCreateFirewallRuleRequest, ::AWS::Route53Resolver::BatchCreateFirewallRuleResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, LimitExceededException, ThrottlingException, ValidationException]

    # Deletes multiple DNS Firewall rules from the specified rule group.
    # Deleting an AutoAllowlist rule also deletes its managed domain list
    # and the domains that you allowed.
    json_operation batch_delete_firewall_rule, "BatchDeleteFirewallRule", ::AWS::Route53Resolver::BatchDeleteFirewallRuleRequest, ::AWS::Route53Resolver::BatchDeleteFirewallRuleResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, LimitExceededException, ThrottlingException, ValidationException]

    # Updates multiple DNS Firewall rules in the specified rule group.
    json_operation batch_update_firewall_rule, "BatchUpdateFirewallRule", ::AWS::Route53Resolver::BatchUpdateFirewallRuleRequest, ::AWS::Route53Resolver::BatchUpdateFirewallRuleResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, LimitExceededException, ThrottlingException, ValidationException]

    # Creates an empty firewall domain list for use in DNS Firewall rules.
    # You can populate the domains for the new list with a file, using
    # ImportFirewallDomains, or with domain strings, using
    # UpdateFirewallDomains.
    json_operation create_firewall_domain_list, "CreateFirewallDomainList", ::AWS::Route53Resolver::CreateFirewallDomainListRequest, ::AWS::Route53Resolver::CreateFirewallDomainListResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, LimitExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a single DNS Firewall rule in the specified rule group. The
    # rule can use any one of the following match sources, and the chosen
    # source must be supplied through the matching request field — they
    # are mutually exclusive:
    #
    # - `FirewallDomainListId` — match a customer-managed or Amazon Web
    #   Services-managed domain list.
    # - `DnsThreatProtection` — match a built-in DNS Firewall Advanced
    #   threat detector (`DGA`, `DNS_TUNNELING`, or `DICTIONARY_DGA`).
    # - `FirewallRuleType` — match one of the rule-type variants:
    #   `FirewallAdvancedContentCategory`, `FirewallAdvancedThreatCategory`,
    #   `DnsThreatProtection`, `PartnerThreatProtection`, or
    #   `AutoAllowlist`. The `PartnerThreatProtection` variant requires an
    #   active Amazon Web Services Marketplace subscription to the named
    #   partner product.
    #
    # For rules that require asynchronous provisioning (the
    # `PartnerThreatProtection` and `AutoAllowlist` rule types), the rule's
    # `Status` begins at `CREATING` and transitions to `COMPLETE` once the
    # rule is provisioned: for `PartnerThreatProtection`, when the
    # marketplace entitlement is verified, and for `AutoAllowlist`, when DNS
    # Firewall has read the look-back window of every VPC that uses the rule
    # group, which can take days for a rule group that thousands of VPCs
    # use. If provisioning of a `PartnerThreatProtection` rule fails,
    # `Status` becomes `CREATION_FAILED` and `StatusMessage` contains a
    # human-readable reason; the rule is then immutable and must be removed
    # with DeleteFirewallRule.
    json_operation create_firewall_rule, "CreateFirewallRule", ::AWS::Route53Resolver::CreateFirewallRuleRequest, ::AWS::Route53Resolver::CreateFirewallRuleResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates an empty DNS Firewall rule group for filtering DNS network
    # traffic in a VPC. You can add rules to the new rule group by calling
    # CreateFirewallRule.
    json_operation create_firewall_rule_group, "CreateFirewallRuleGroup", ::AWS::Route53Resolver::CreateFirewallRuleGroupRequest, ::AWS::Route53Resolver::CreateFirewallRuleGroupResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, LimitExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a Route 53 Resolver on an Outpost.
    #
    # **Note:**
    #
    # This operation applies to first-generation Outposts only. By default,
    # Amazon Web Services doesn't set up 				Resolver on second-generation
    # Outposts. To use Resolver on a second-generation Outpost, contact
    # 				Amazon Web Services Support. If your second-generation Outpost
    # already has Resolver, it keeps it.
    json_operation create_outpost_resolver, "CreateOutpostResolver", ::AWS::Route53Resolver::CreateOutpostResolverRequest, ::AWS::Route53Resolver::CreateOutpostResolverResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a Resolver endpoint. There are two types of Resolver
    # endpoints, inbound and outbound:
    #
    # - An *inbound Resolver endpoint* forwards DNS queries to the DNS
    #   service for a VPC from your network.
    # - An *outbound Resolver endpoint* forwards DNS queries from the DNS
    #   service for a VPC to your network.
    json_operation create_resolver_endpoint, "CreateResolverEndpoint", ::AWS::Route53Resolver::CreateResolverEndpointRequest, ::AWS::Route53Resolver::CreateResolverEndpointResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Creates a Resolver query logging configuration, which defines where
    # you want Resolver to save DNS query logs that originate in your VPCs.
    # 			Resolver can log queries only for VPCs that are in the same Region
    # as the query logging configuration.
    #
    # To specify which VPCs you want to log queries for, you use
    # `AssociateResolverQueryLogConfig`. For more information, see
    # 			[AssociateResolverQueryLogConfig](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_AssociateResolverQueryLogConfig.html).
    #
    # You can optionally use Resource Access Manager (RAM) to share a query
    # logging configuration with other Amazon Web Services accounts. The
    # other accounts 			can then associate VPCs with the configuration. The
    # query logs that Resolver creates for a configuration include all DNS
    # queries that originate in all 			VPCs that are associated with the
    # configuration.
    json_operation create_resolver_query_log_config, "CreateResolverQueryLogConfig", ::AWS::Route53Resolver::CreateResolverQueryLogConfigRequest, ::AWS::Route53Resolver::CreateResolverQueryLogConfigResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException],
      idempotency_token: true

    # For DNS queries that originate in your VPCs, specifies which Resolver
    # endpoint the queries pass through, 			one domain name that you want to
    # forward to your network, and the IP addresses of the DNS resolvers in
    # your network.
    json_operation create_resolver_rule, "CreateResolverRule", ::AWS::Route53Resolver::CreateResolverRuleRequest, ::AWS::Route53Resolver::CreateResolverRuleResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    # Deletes the specified domain list.
    json_operation delete_firewall_domain_list, "DeleteFirewallDomainList", ::AWS::Route53Resolver::DeleteFirewallDomainListRequest, ::AWS::Route53Resolver::DeleteFirewallDomainListResponse,
      errors: [AccessDeniedException, ConflictException, InternalServiceErrorException, ResourceNotFoundException, ThrottlingException]

    # Deletes the specified firewall rule. Identify the rule using either
    # `FirewallDomainListId` (for domain-list and DNS Firewall Advanced
    # rules) or `FirewallThreatProtectionId` (for partner-managed and DNS
    # Firewall Advanced rules) — together with `FirewallRuleGroupId`.
    #
    # `DeleteFirewallRule` is the only operation that succeeds against a
    # rule whose `Status` is `CREATION_FAILED`.
    #
    # To delete an AutoAllowlist rule, identify it by
    # `FirewallThreatProtectionId`. Deleting an AutoAllowlist rule also
    # deletes its managed domain list and the domains that you allowed.
    json_operation delete_firewall_rule, "DeleteFirewallRule", ::AWS::Route53Resolver::DeleteFirewallRuleRequest, ::AWS::Route53Resolver::DeleteFirewallRuleResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes the specified firewall rule group.
    json_operation delete_firewall_rule_group, "DeleteFirewallRuleGroup", ::AWS::Route53Resolver::DeleteFirewallRuleGroupRequest, ::AWS::Route53Resolver::DeleteFirewallRuleGroupResponse,
      errors: [AccessDeniedException, ConflictException, InternalServiceErrorException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a Resolver on the Outpost.
    #
    # **Note:**
    #
    # This operation applies to first-generation Outposts only. On
    # second-generation Outposts, Resolver 				is managed automatically by
    # Amazon Web Services and can't be deleted directly. To opt out of
    # Resolver on 				second-generation Outposts, contact Amazon Web
    # Services Support.
    json_operation delete_outpost_resolver, "DeleteOutpostResolver", ::AWS::Route53Resolver::DeleteOutpostResolverRequest, ::AWS::Route53Resolver::DeleteOutpostResolverResponse,
      errors: [AccessDeniedException, ConflictException, InternalServiceErrorException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a Resolver endpoint. The effect of deleting a Resolver
    # endpoint depends on whether it's an inbound or an outbound 			Resolver
    # endpoint:
    #
    # - **Inbound**: DNS queries from your network are no longer routed to
    #   the DNS service for the specified VPC.
    # - **Outbound**: DNS queries from a VPC are no longer routed to your
    #   network.
    json_operation delete_resolver_endpoint, "DeleteResolverEndpoint", ::AWS::Route53Resolver::DeleteResolverEndpointRequest, ::AWS::Route53Resolver::DeleteResolverEndpointResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes a query logging configuration. When you delete a
    # configuration, Resolver stops logging DNS queries for all of the
    # Amazon VPCs that are 			associated with the configuration. This also
    # applies if the query logging configuration is shared with other Amazon
    # Web Services accounts, and 			the other accounts have associated VPCs
    # with the shared configuration.
    #
    # Before you can delete a query logging configuration, you must first
    # disassociate all VPCs from the configuration. See
    # 			[DisassociateResolverQueryLogConfig](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_DisassociateResolverQueryLogConfig.html).
    #
    # If you used Resource Access Manager (RAM) to share a query logging
    # configuration with other accounts, you must stop sharing 			the
    # configuration before you can delete a configuration. The accounts that
    # you shared the configuration with can first disassociate VPCs 			that
    # they associated with the configuration, but that's not necessary. If
    # you stop sharing the configuration, those VPCs are automatically
    # 			disassociated from the configuration.
    json_operation delete_resolver_query_log_config, "DeleteResolverQueryLogConfig", ::AWS::Route53Resolver::DeleteResolverQueryLogConfigRequest, ::AWS::Route53Resolver::DeleteResolverQueryLogConfigResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes a Resolver rule. Before you can delete a Resolver rule, you
    # must disassociate it from all the VPCs that you 			associated the
    # Resolver rule with. For more information, see
    # 			[DisassociateResolverRule](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_DisassociateResolverRule.html).
    json_operation delete_resolver_rule, "DeleteResolverRule", ::AWS::Route53Resolver::DeleteResolverRuleRequest, ::AWS::Route53Resolver::DeleteResolverRuleResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ThrottlingException]

    # Disassociates a FirewallRuleGroup from a VPC, to remove DNS filtering
    # from the VPC.
    json_operation disassociate_firewall_rule_group, "DisassociateFirewallRuleGroup", ::AWS::Route53Resolver::DisassociateFirewallRuleGroupRequest, ::AWS::Route53Resolver::DisassociateFirewallRuleGroupResponse,
      errors: [AccessDeniedException, ConflictException, InternalServiceErrorException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes IP addresses from an inbound or an outbound Resolver endpoint.
    # If you want to remove more than one IP address, 			submit one
    # `DisassociateResolverEndpointIpAddress` request for each IP address.
    #
    # To add an IP address to an endpoint, see
    # 			[AssociateResolverEndpointIpAddress](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_AssociateResolverEndpointIpAddress.html).
    json_operation disassociate_resolver_endpoint_ip_address, "DisassociateResolverEndpointIpAddress", ::AWS::Route53Resolver::DisassociateResolverEndpointIpAddressRequest, ::AWS::Route53Resolver::DisassociateResolverEndpointIpAddressResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidRequestException, ResourceExistsException, ResourceNotFoundException, ThrottlingException]

    # Disassociates a VPC from a query logging configuration.
    #
    # **Note:**
    #
    # Before you can delete a query logging configuration, you must first
    # disassociate all VPCs 				from the configuration. If you used Resource
    # Access Manager (RAM) to share a 				query logging configuration with
    # other accounts, VPCs can be disassociated from the 				configuration
    # in the following ways:
    #
    # - The accounts that you shared the configuration with can disassociate
    #   VPCs from the configuration.
    # - You can stop sharing the configuration.
    json_operation disassociate_resolver_query_log_config, "DisassociateResolverQueryLogConfig", ::AWS::Route53Resolver::DisassociateResolverQueryLogConfigRequest, ::AWS::Route53Resolver::DisassociateResolverQueryLogConfigResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Removes the association between a specified Resolver rule and a
    # specified VPC.
    #
    # **Important:**
    #
    # If you disassociate a Resolver rule from a VPC, Resolver stops
    # forwarding DNS queries for the 				domain name that you specified in
    # the Resolver rule.
    json_operation disassociate_resolver_rule, "DisassociateResolverRule", ::AWS::Route53Resolver::DisassociateResolverRuleRequest, ::AWS::Route53Resolver::DisassociateResolverRuleResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Retrieves the configuration of the firewall behavior provided by DNS
    # Firewall for a 			single VPC from Amazon Virtual Private Cloud (Amazon
    # VPC).
    json_operation get_firewall_config, "GetFirewallConfig", ::AWS::Route53Resolver::GetFirewallConfigRequest, ::AWS::Route53Resolver::GetFirewallConfigResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the specified firewall domain list.
    json_operation get_firewall_domain_list, "GetFirewallDomainList", ::AWS::Route53Resolver::GetFirewallDomainListRequest, ::AWS::Route53Resolver::GetFirewallDomainListResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, ResourceNotFoundException, ThrottlingException]

    # Retrieves the specified firewall rule group.
    json_operation get_firewall_rule_group, "GetFirewallRuleGroup", ::AWS::Route53Resolver::GetFirewallRuleGroupRequest, ::AWS::Route53Resolver::GetFirewallRuleGroupResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, ResourceNotFoundException, ThrottlingException]

    # Retrieves a firewall rule group association, which enables DNS
    # filtering for a VPC with one rule group. A VPC can have more than one
    # firewall rule group association, and a rule group can be associated
    # with more than one VPC.
    json_operation get_firewall_rule_group_association, "GetFirewallRuleGroupAssociation", ::AWS::Route53Resolver::GetFirewallRuleGroupAssociationRequest, ::AWS::Route53Resolver::GetFirewallRuleGroupAssociationResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, ResourceNotFoundException, ThrottlingException]

    # Returns the Identity and Access Management (Amazon Web Services IAM)
    # policy for sharing the 	specified rule group. You can use the policy
    # to share the rule group using Resource Access Manager (RAM).
    json_operation get_firewall_rule_group_policy, "GetFirewallRuleGroupPolicy", ::AWS::Route53Resolver::GetFirewallRuleGroupPolicyRequest, ::AWS::Route53Resolver::GetFirewallRuleGroupPolicyResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about a specified Resolver on the Outpost, such as
    # its instance count and 			type, name, and the current status of the
    # Resolver.
    json_operation get_outpost_resolver, "GetOutpostResolver", ::AWS::Route53Resolver::GetOutpostResolverRequest, ::AWS::Route53Resolver::GetOutpostResolverResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the behavior configuration of Route 53 Resolver behavior
    # for a single VPC from 				Amazon Virtual Private Cloud.
    json_operation get_resolver_config, "GetResolverConfig", ::AWS::Route53Resolver::GetResolverConfigRequest, ::AWS::Route53Resolver::GetResolverConfigResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets DNSSEC validation information for a specified resource.
    json_operation get_resolver_dnssec_config, "GetResolverDnssecConfig", ::AWS::Route53Resolver::GetResolverDnssecConfigRequest, ::AWS::Route53Resolver::GetResolverDnssecConfigResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Gets information about a specified Resolver endpoint, such as whether
    # it's an inbound or an outbound Resolver endpoint, and the 			current
    # status of the endpoint.
    json_operation get_resolver_endpoint, "GetResolverEndpoint", ::AWS::Route53Resolver::GetResolverEndpointRequest, ::AWS::Route53Resolver::GetResolverEndpointResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, ResourceNotFoundException, ThrottlingException]

    # Gets information about a specified Resolver query logging
    # configuration, such as the number of VPCs that the configuration 			is
    # logging queries for and the location that logs are sent to.
    json_operation get_resolver_query_log_config, "GetResolverQueryLogConfig", ::AWS::Route53Resolver::GetResolverQueryLogConfigRequest, ::AWS::Route53Resolver::GetResolverQueryLogConfigResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Gets information about a specified association between a Resolver
    # query logging configuration and an Amazon VPC. When you associate a
    # VPC 			with a query logging configuration, Resolver logs DNS queries
    # that originate in that VPC.
    json_operation get_resolver_query_log_config_association, "GetResolverQueryLogConfigAssociation", ::AWS::Route53Resolver::GetResolverQueryLogConfigAssociationRequest, ::AWS::Route53Resolver::GetResolverQueryLogConfigAssociationResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Gets information about a query logging policy. A query logging policy
    # specifies the Resolver query logging 			operations and resources that
    # you want to allow another Amazon Web Services account to be able to
    # use.
    json_operation get_resolver_query_log_config_policy, "GetResolverQueryLogConfigPolicy", ::AWS::Route53Resolver::GetResolverQueryLogConfigPolicyRequest, ::AWS::Route53Resolver::GetResolverQueryLogConfigPolicyResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidRequestException, UnknownResourceException]

    # Gets information about a specified Resolver rule, such as the domain
    # name that the rule forwards DNS queries for and the ID of the
    # 			outbound Resolver endpoint that the rule is associated with.
    json_operation get_resolver_rule, "GetResolverRule", ::AWS::Route53Resolver::GetResolverRuleRequest, ::AWS::Route53Resolver::GetResolverRuleResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, ResourceNotFoundException, ThrottlingException]

    # Gets information about an association between a specified Resolver
    # rule and a VPC. You associate a Resolver rule and a VPC using
    # 			[AssociateResolverRule](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_AssociateResolverRule.html).
    json_operation get_resolver_rule_association, "GetResolverRuleAssociation", ::AWS::Route53Resolver::GetResolverRuleAssociationRequest, ::AWS::Route53Resolver::GetResolverRuleAssociationResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, ResourceNotFoundException, ThrottlingException]

    # Gets information about the Resolver rule policy for a specified rule.
    # A Resolver rule policy includes the rule that you want to share
    # 			with another account, the account that you want to share the rule
    # with, and the Resolver operations that you want to allow the account
    # to use.
    json_operation get_resolver_rule_policy, "GetResolverRulePolicy", ::AWS::Route53Resolver::GetResolverRulePolicyRequest, ::AWS::Route53Resolver::GetResolverRulePolicyResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, UnknownResourceException]

    # Imports domain names from a file into a domain list, for use in a DNS
    # firewall rule group.
    #
    # You can't import into an AutoAllowlist rule's managed domain list. To
    # seed such a list, specify `ImportFromFirewallDomainListId` when you
    # create the rule.
    #
    # Each domain specification in your domain list must satisfy the
    # following 	requirements:
    #
    # - It can optionally start with `*` (asterisk).
    # - With the exception of the optional starting asterisk, it must only
    #   contain the following characters: `A-Z`, `a-z`, `0-9`, `-` (hyphen).
    # - It must be from 1-255 characters in length.
    json_operation import_firewall_domains, "ImportFirewallDomains", ::AWS::Route53Resolver::ImportFirewallDomainsRequest, ::AWS::Route53Resolver::ImportFirewallDomainsResponse,
      errors: [AccessDeniedException, ConflictException, InternalServiceErrorException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the firewall configurations that you have defined. DNS
    # Firewall uses the configurations to manage firewall behavior for your
    # VPCs.
    #
    # A single call might return only a partial list of the configurations.
    # For information, see `MaxResults`.
    json_operation list_firewall_configs, "ListFirewallConfigs", ::AWS::Route53Resolver::ListFirewallConfigsRequest, ::AWS::Route53Resolver::ListFirewallConfigsResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, ThrottlingException, ValidationException]

    # Retrieves the firewall domain lists that you have defined. For each
    # firewall domain list, you can retrieve the domains that are defined
    # for a list by calling ListFirewallDomains.
    #
    # A single call to this list operation might return only a partial list
    # of the domain lists. For information, see `MaxResults`.
    json_operation list_firewall_domain_lists, "ListFirewallDomainLists", ::AWS::Route53Resolver::ListFirewallDomainListsRequest, ::AWS::Route53Resolver::ListFirewallDomainListsResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, ThrottlingException, ValidationException]

    # Retrieves the domains that you have defined for the specified firewall
    # domain list.
    #
    # A single call might return only a partial list of the domains. For
    # information, see `MaxResults`.
    json_operation list_firewall_domains, "ListFirewallDomains", ::AWS::Route53Resolver::ListFirewallDomainsRequest, ::AWS::Route53Resolver::ListFirewallDomainsResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the domains of an AutoAllowlist firewall rule. Only the
    # owner of the rule group can call this operation. Results are
    # paginated. Use `MaxResults` and `NextToken` to retrieve additional
    # domains.
    #
    # Identify the rule by `FirewallThreatProtectionId` to get the domains
    # that DNS Firewall observed in the VPCs that use the rule group,
    # through a rule group association or through a Route 53 Profile that
    # includes the rule group, including VPCs in other accounts. Each domain
    # is returned with its `DomainStatus` and request counts. Use
    # `QueryOptions` to filter and sort the results.
    #
    # Identify the rule's managed domain list by `FirewallDomainListId` to
    # get the domains that the rule currently allows. For any other domain
    # list, use ListFirewallDomains.
    json_operation list_firewall_rule_domains, "ListFirewallRuleDomains", ::AWS::Route53Resolver::ListFirewallRuleDomainsRequest, ::AWS::Route53Resolver::ListFirewallRuleDomainsResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the firewall rule group associations that you have defined.
    # Each association enables DNS filtering for a VPC with one rule group.
    #
    # A single call might return only a partial list of the associations.
    # For information, see `MaxResults`.
    json_operation list_firewall_rule_group_associations, "ListFirewallRuleGroupAssociations", ::AWS::Route53Resolver::ListFirewallRuleGroupAssociationsRequest, ::AWS::Route53Resolver::ListFirewallRuleGroupAssociationsResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, ThrottlingException, ValidationException]

    # Retrieves the minimal high-level information for the rule groups that
    # you have defined.
    #
    # A single call might return only a partial list of the rule groups. For
    # information, see `MaxResults`.
    json_operation list_firewall_rule_groups, "ListFirewallRuleGroups", ::AWS::Route53Resolver::ListFirewallRuleGroupsRequest, ::AWS::Route53Resolver::ListFirewallRuleGroupsResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, ThrottlingException, ValidationException]

    # Retrieves the firewall rules that you have defined for the specified
    # firewall rule group. DNS Firewall uses the rules in a rule group to
    # filter DNS network traffic for a VPC.
    #
    # A single call might return only a partial list of the rules. For
    # information, see `MaxResults`.
    #
    # For rules that require asynchronous provisioning, the response
    # includes `Status` (see FirewallRule) and, on failure, `StatusMessage`
    # with the reason.
    json_operation list_firewall_rules, "ListFirewallRules", ::AWS::Route53Resolver::ListFirewallRulesRequest, ::AWS::Route53Resolver::ListFirewallRulesResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the rule-type variants that can be used in the
    # `FirewallRuleType` field of CreateFirewallRule and UpdateFirewallRule.
    # Each returned FirewallRuleTypeDefinition identifies one variant +
    # value combination — for example, `FirewallAdvancedContentCategory` +
    # `VIOLENCE_AND_HATE_SPEECH`, or `PartnerThreatProtection` + a
    # partner-managed feed.
    #
    # The supported `RuleType` filter values are
    # `FirewallAdvancedContentCategory`, `FirewallAdvancedThreatCategory`,
    # `DnsThreatProtection`, and `PartnerThreatProtection`. When a returned
    # definition's variant requires an external subscription (currently only
    # `PartnerThreatProtection`), the response also includes a
    # SubscriptionInfo identifying the Amazon Web Services Marketplace
    # product that backs it; absence of `SubscriptionInfo` means the variant
    # is fully managed by Amazon Web Services and requires no separate
    # subscription.
    json_operation list_firewall_rule_types, "ListFirewallRuleTypes", ::AWS::Route53Resolver::ListFirewallRuleTypesRequest, ::AWS::Route53Resolver::ListFirewallRuleTypesResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, ThrottlingException, ValidationException]

    # Lists all the Resolvers on Outposts that were created using the
    # current Amazon Web Services account.
    json_operation list_outpost_resolvers, "ListOutpostResolvers", ::AWS::Route53Resolver::ListOutpostResolversRequest, ::AWS::Route53Resolver::ListOutpostResolversResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the Resolver configurations that you have defined.
    # 			Route 53 Resolver uses the configurations to manage DNS resolution
    # behavior for your VPCs.
    json_operation list_resolver_configs, "ListResolverConfigs", ::AWS::Route53Resolver::ListResolverConfigsRequest, ::AWS::Route53Resolver::ListResolverConfigsResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidNextTokenException, InvalidParameterException, InvalidRequestException, ThrottlingException, ValidationException]

    # Lists the configurations for DNSSEC validation that are associated
    # with the current Amazon Web Services account.
    json_operation list_resolver_dnssec_configs, "ListResolverDnssecConfigs", ::AWS::Route53Resolver::ListResolverDnssecConfigsRequest, ::AWS::Route53Resolver::ListResolverDnssecConfigsResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidNextTokenException, InvalidParameterException, InvalidRequestException, ThrottlingException]

    # Gets the IP addresses for a specified Resolver endpoint.
    json_operation list_resolver_endpoint_ip_addresses, "ListResolverEndpointIpAddresses", ::AWS::Route53Resolver::ListResolverEndpointIpAddressesRequest, ::AWS::Route53Resolver::ListResolverEndpointIpAddressesResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidNextTokenException, InvalidParameterException, ResourceNotFoundException, ThrottlingException]

    # Lists all the Resolver endpoints that were created using the current
    # Amazon Web Services account.
    json_operation list_resolver_endpoints, "ListResolverEndpoints", ::AWS::Route53Resolver::ListResolverEndpointsRequest, ::AWS::Route53Resolver::ListResolverEndpointsResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidNextTokenException, InvalidParameterException, InvalidRequestException, ThrottlingException]

    # Lists information about associations between Amazon VPCs and query
    # logging configurations.
    json_operation list_resolver_query_log_config_associations, "ListResolverQueryLogConfigAssociations", ::AWS::Route53Resolver::ListResolverQueryLogConfigAssociationsRequest, ::AWS::Route53Resolver::ListResolverQueryLogConfigAssociationsResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidRequestException, LimitExceededException, ThrottlingException]

    # Lists information about the specified query logging configurations.
    # Each configuration defines where you want Resolver to save 			DNS
    # query logs and specifies the VPCs that you want to log queries for.
    json_operation list_resolver_query_log_configs, "ListResolverQueryLogConfigs", ::AWS::Route53Resolver::ListResolverQueryLogConfigsRequest, ::AWS::Route53Resolver::ListResolverQueryLogConfigsResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidNextTokenException, InvalidParameterException, InvalidRequestException, ThrottlingException]

    # Lists the associations that were created between Resolver rules and
    # VPCs using the current Amazon Web Services account.
    json_operation list_resolver_rule_associations, "ListResolverRuleAssociations", ::AWS::Route53Resolver::ListResolverRuleAssociationsRequest, ::AWS::Route53Resolver::ListResolverRuleAssociationsResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidNextTokenException, InvalidParameterException, InvalidRequestException, ThrottlingException]

    # Lists the Resolver rules that were created using the current Amazon
    # Web Services account.
    json_operation list_resolver_rules, "ListResolverRules", ::AWS::Route53Resolver::ListResolverRulesRequest, ::AWS::Route53Resolver::ListResolverRulesResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidNextTokenException, InvalidParameterException, InvalidRequestException, ThrottlingException]

    # Lists the tags that you associated with the specified resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Route53Resolver::ListTagsForResourceRequest, ::AWS::Route53Resolver::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidNextTokenException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Attaches an Identity and Access Management (Amazon Web Services IAM)
    # policy for sharing the rule 			group. You can use the policy to share
    # the rule group using Resource Access Manager 			(RAM).
    json_operation put_firewall_rule_group_policy, "PutFirewallRuleGroupPolicy", ::AWS::Route53Resolver::PutFirewallRuleGroupPolicyRequest, ::AWS::Route53Resolver::PutFirewallRuleGroupPolicyResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Specifies an Amazon Web Services account that you want to share a
    # query logging configuration with, the query logging configuration that
    # you want to share, 			and the operations that you want the account to
    # be able to perform on the configuration.
    json_operation put_resolver_query_log_config_policy, "PutResolverQueryLogConfigPolicy", ::AWS::Route53Resolver::PutResolverQueryLogConfigPolicyRequest, ::AWS::Route53Resolver::PutResolverQueryLogConfigPolicyResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidPolicyDocument, InvalidRequestException, UnknownResourceException]

    # Specifies an Amazon Web Services rule that you want to share with
    # another account, the account that you want to share the rule with,
    # 			and the operations that you want the account to be able to perform
    # on the rule.
    json_operation put_resolver_rule_policy, "PutResolverRulePolicy", ::AWS::Route53Resolver::PutResolverRulePolicyRequest, ::AWS::Route53Resolver::PutResolverRulePolicyResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidPolicyDocument, UnknownResourceException]

    # Adds one or more tags to a specified resource.
    json_operation tag_resource, "TagResource", ::AWS::Route53Resolver::TagResourceRequest, ::AWS::Route53Resolver::TagResourceResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidRequestException, InvalidTagException, LimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Removes one or more tags from a specified resource.
    json_operation untag_resource, "UntagResource", ::AWS::Route53Resolver::UntagResourceRequest, ::AWS::Route53Resolver::UntagResourceResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the configuration of the firewall behavior provided by DNS
    # Firewall for a single 			VPC from Amazon Virtual Private Cloud (Amazon
    # VPC).
    json_operation update_firewall_config, "UpdateFirewallConfig", ::AWS::Route53Resolver::UpdateFirewallConfigRequest, ::AWS::Route53Resolver::UpdateFirewallConfigResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the firewall domain list from an array of domain
    # specifications.
    #
    # For an AutoAllowlist rule's managed domain list, use `ADD` to approve
    # observed domains, `REMOVE` to stop allowing domains, unless a wildcard
    # entry that's still on the list matches them, and `DENY` to dismiss
    # observed domains. `REPLACE` and ImportFirewallDomains aren't supported
    # for these lists.
    #
    # DNS Firewall throttles `UpdateFirewallDomains` requests based on both
    # the request rate and the total number of domains across your requests.
    #
    # **Best Practice for Updating Domain Lists**
    #
    # If you only need to modify a subset of domains, use the `ADD` or
    # `REMOVE` operations instead of `REPLACE`. With `REPLACE`, you send the
    # complete list you want to end up with, and throttling counts every
    # domain in that request, including domains that aren't changing, which
    # can use up your available throttling capacity.
    json_operation update_firewall_domains, "UpdateFirewallDomains", ::AWS::Route53Resolver::UpdateFirewallDomainsRequest, ::AWS::Route53Resolver::UpdateFirewallDomainsResponse,
      errors: [AccessDeniedException, ConflictException, InternalServiceErrorException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the specified firewall rule. The rule's `FirewallRuleType`,
    # `FirewallDomainListId`, and top-level `DnsThreatProtection` match
    # source cannot be changed after creation. Rules whose `Status` is
    # `CREATING` or `CREATION_FAILED` cannot be updated; remove a failed
    # rule with DeleteFirewallRule.
    json_operation update_firewall_rule, "UpdateFirewallRule", ::AWS::Route53Resolver::UpdateFirewallRuleRequest, ::AWS::Route53Resolver::UpdateFirewallRuleResponse,
      errors: [AccessDeniedException, ConflictException, InternalServiceErrorException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Changes the association of a FirewallRuleGroup with a VPC. The
    # association enables DNS filtering for the VPC.
    json_operation update_firewall_rule_group_association, "UpdateFirewallRuleGroupAssociation", ::AWS::Route53Resolver::UpdateFirewallRuleGroupAssociationRequest, ::AWS::Route53Resolver::UpdateFirewallRuleGroupAssociationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServiceErrorException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # You can use `UpdateOutpostResolver` to update the instance count,
    # type, or name of a Resolver on an Outpost.
    #
    # **Note:**
    #
    # This operation applies to first-generation Outposts only. On
    # second-generation Outposts, Resolver 				is managed automatically by
    # Amazon Web Services and can't be updated directly.
    json_operation update_outpost_resolver, "UpdateOutpostResolver", ::AWS::Route53Resolver::UpdateOutpostResolverRequest, ::AWS::Route53Resolver::UpdateOutpostResolverResponse,
      errors: [AccessDeniedException, ConflictException, InternalServiceErrorException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates the behavior configuration of Route 53 Resolver behavior for
    # a single VPC from 				Amazon Virtual Private Cloud.
    json_operation update_resolver_config, "UpdateResolverConfig", ::AWS::Route53Resolver::UpdateResolverConfigRequest, ::AWS::Route53Resolver::UpdateResolverConfigResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException, ValidationException]

    # Updates an existing DNSSEC validation configuration. If there is no
    # existing DNSSEC validation configuration, one is created.
    json_operation update_resolver_dnssec_config, "UpdateResolverDnssecConfig", ::AWS::Route53Resolver::UpdateResolverDnssecConfigRequest, ::AWS::Route53Resolver::UpdateResolverDnssecConfigResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the name, or endpoint type for an inbound or an outbound
    # Resolver endpoint. 			You can only update between IPV4 and DUALSTACK,
    # IPV6 endpoint type can't be updated to other type.
    json_operation update_resolver_endpoint, "UpdateResolverEndpoint", ::AWS::Route53Resolver::UpdateResolverEndpointRequest, ::AWS::Route53Resolver::UpdateResolverEndpointResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates settings for a specified Resolver rule. `ResolverRuleId` is
    # required, and all other parameters are optional. 			If you don't
    # specify a parameter, it retains its current value.
    json_operation update_resolver_rule, "UpdateResolverRule", ::AWS::Route53Resolver::UpdateResolverRuleRequest, ::AWS::Route53Resolver::UpdateResolverRuleResponse,
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidParameterException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException]

    def list_firewall_configs_pages(input : ListFirewallConfigsRequest) : ::Iterator(ListFirewallConfigsResponse)
      Paginators::ListFirewallConfigs.new(self, input)
    end

    define_kwargs_overload(:list_firewall_configs_pages, ListFirewallConfigsRequest, ::Iterator(ListFirewallConfigsResponse))

    def list_firewall_configs_each_item(input : ListFirewallConfigsRequest) : ::Iterator(FirewallConfig)
      list_firewall_configs_pages(input).flat_map do |page|
        page.firewall_configs || ::Array(FirewallConfig?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_firewall_configs_each_item, ListFirewallConfigsRequest, ::Iterator(FirewallConfig))

    def list_firewall_domain_lists_pages(input : ListFirewallDomainListsRequest) : ::Iterator(ListFirewallDomainListsResponse)
      Paginators::ListFirewallDomainLists.new(self, input)
    end

    define_kwargs_overload(:list_firewall_domain_lists_pages, ListFirewallDomainListsRequest, ::Iterator(ListFirewallDomainListsResponse))

    def list_firewall_domain_lists_each_item(input : ListFirewallDomainListsRequest) : ::Iterator(FirewallDomainListMetadata)
      list_firewall_domain_lists_pages(input).flat_map do |page|
        page.firewall_domain_lists || ::Array(FirewallDomainListMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_firewall_domain_lists_each_item, ListFirewallDomainListsRequest, ::Iterator(FirewallDomainListMetadata))

    def list_firewall_domains_pages(input : ListFirewallDomainsRequest) : ::Iterator(ListFirewallDomainsResponse)
      Paginators::ListFirewallDomains.new(self, input)
    end

    define_kwargs_overload(:list_firewall_domains_pages, ListFirewallDomainsRequest, ::Iterator(ListFirewallDomainsResponse))

    def list_firewall_domains_each_item(input : ListFirewallDomainsRequest) : ::Iterator(::String)
      list_firewall_domains_pages(input).flat_map do |page|
        page.domains || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_firewall_domains_each_item, ListFirewallDomainsRequest, ::Iterator(::String))

    def list_firewall_rule_domains_pages(input : ListFirewallRuleDomainsRequest) : ::Iterator(ListFirewallRuleDomainsResponse)
      Paginators::ListFirewallRuleDomains.new(self, input)
    end

    define_kwargs_overload(:list_firewall_rule_domains_pages, ListFirewallRuleDomainsRequest, ::Iterator(ListFirewallRuleDomainsResponse))

    def list_firewall_rule_domains_each_item(input : ListFirewallRuleDomainsRequest) : ::Iterator(FirewallRuleDomain)
      list_firewall_rule_domains_pages(input).flat_map do |page|
        page.domains || ::Array(FirewallRuleDomain?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_firewall_rule_domains_each_item, ListFirewallRuleDomainsRequest, ::Iterator(FirewallRuleDomain))

    def list_firewall_rule_group_associations_pages(input : ListFirewallRuleGroupAssociationsRequest) : ::Iterator(ListFirewallRuleGroupAssociationsResponse)
      Paginators::ListFirewallRuleGroupAssociations.new(self, input)
    end

    define_kwargs_overload(:list_firewall_rule_group_associations_pages, ListFirewallRuleGroupAssociationsRequest, ::Iterator(ListFirewallRuleGroupAssociationsResponse))

    def list_firewall_rule_group_associations_each_item(input : ListFirewallRuleGroupAssociationsRequest) : ::Iterator(FirewallRuleGroupAssociation)
      list_firewall_rule_group_associations_pages(input).flat_map do |page|
        page.firewall_rule_group_associations || ::Array(FirewallRuleGroupAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_firewall_rule_group_associations_each_item, ListFirewallRuleGroupAssociationsRequest, ::Iterator(FirewallRuleGroupAssociation))

    def list_firewall_rule_groups_pages(input : ListFirewallRuleGroupsRequest) : ::Iterator(ListFirewallRuleGroupsResponse)
      Paginators::ListFirewallRuleGroups.new(self, input)
    end

    define_kwargs_overload(:list_firewall_rule_groups_pages, ListFirewallRuleGroupsRequest, ::Iterator(ListFirewallRuleGroupsResponse))

    def list_firewall_rule_groups_each_item(input : ListFirewallRuleGroupsRequest) : ::Iterator(FirewallRuleGroupMetadata)
      list_firewall_rule_groups_pages(input).flat_map do |page|
        page.firewall_rule_groups || ::Array(FirewallRuleGroupMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_firewall_rule_groups_each_item, ListFirewallRuleGroupsRequest, ::Iterator(FirewallRuleGroupMetadata))

    def list_firewall_rules_pages(input : ListFirewallRulesRequest) : ::Iterator(ListFirewallRulesResponse)
      Paginators::ListFirewallRules.new(self, input)
    end

    define_kwargs_overload(:list_firewall_rules_pages, ListFirewallRulesRequest, ::Iterator(ListFirewallRulesResponse))

    def list_firewall_rules_each_item(input : ListFirewallRulesRequest) : ::Iterator(FirewallRule)
      list_firewall_rules_pages(input).flat_map do |page|
        page.firewall_rules || ::Array(FirewallRule?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_firewall_rules_each_item, ListFirewallRulesRequest, ::Iterator(FirewallRule))

    def list_firewall_rule_types_pages(input : ListFirewallRuleTypesRequest) : ::Iterator(ListFirewallRuleTypesResponse)
      Paginators::ListFirewallRuleTypes.new(self, input)
    end

    define_kwargs_overload(:list_firewall_rule_types_pages, ListFirewallRuleTypesRequest, ::Iterator(ListFirewallRuleTypesResponse))

    def list_firewall_rule_types_each_item(input : ListFirewallRuleTypesRequest) : ::Iterator(FirewallRuleTypeDefinition)
      list_firewall_rule_types_pages(input).flat_map do |page|
        page.firewall_rule_types || ::Array(FirewallRuleTypeDefinition?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_firewall_rule_types_each_item, ListFirewallRuleTypesRequest, ::Iterator(FirewallRuleTypeDefinition))

    def list_outpost_resolvers_pages(input : ListOutpostResolversRequest) : ::Iterator(ListOutpostResolversResponse)
      Paginators::ListOutpostResolvers.new(self, input)
    end

    define_kwargs_overload(:list_outpost_resolvers_pages, ListOutpostResolversRequest, ::Iterator(ListOutpostResolversResponse))

    def list_outpost_resolvers_each_item(input : ListOutpostResolversRequest) : ::Iterator(OutpostResolver)
      list_outpost_resolvers_pages(input).flat_map do |page|
        page.outpost_resolvers || ::Array(OutpostResolver?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_outpost_resolvers_each_item, ListOutpostResolversRequest, ::Iterator(OutpostResolver))

    def list_resolver_configs_pages(input : ListResolverConfigsRequest) : ::Iterator(ListResolverConfigsResponse)
      Paginators::ListResolverConfigs.new(self, input)
    end

    define_kwargs_overload(:list_resolver_configs_pages, ListResolverConfigsRequest, ::Iterator(ListResolverConfigsResponse))

    def list_resolver_configs_each_item(input : ListResolverConfigsRequest) : ::Iterator(ResolverConfig)
      list_resolver_configs_pages(input).flat_map do |page|
        page.resolver_configs || ::Array(ResolverConfig?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resolver_configs_each_item, ListResolverConfigsRequest, ::Iterator(ResolverConfig))

    def list_resolver_dnssec_configs_pages(input : ListResolverDnssecConfigsRequest) : ::Iterator(ListResolverDnssecConfigsResponse)
      Paginators::ListResolverDnssecConfigs.new(self, input)
    end

    define_kwargs_overload(:list_resolver_dnssec_configs_pages, ListResolverDnssecConfigsRequest, ::Iterator(ListResolverDnssecConfigsResponse))

    def list_resolver_dnssec_configs_each_item(input : ListResolverDnssecConfigsRequest) : ::Iterator(ResolverDnssecConfig)
      list_resolver_dnssec_configs_pages(input).flat_map do |page|
        page.resolver_dnssec_configs || ::Array(ResolverDnssecConfig?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resolver_dnssec_configs_each_item, ListResolverDnssecConfigsRequest, ::Iterator(ResolverDnssecConfig))

    def list_resolver_endpoint_ip_addresses_pages(input : ListResolverEndpointIpAddressesRequest) : ::Iterator(ListResolverEndpointIpAddressesResponse)
      Paginators::ListResolverEndpointIpAddresses.new(self, input)
    end

    define_kwargs_overload(:list_resolver_endpoint_ip_addresses_pages, ListResolverEndpointIpAddressesRequest, ::Iterator(ListResolverEndpointIpAddressesResponse))

    def list_resolver_endpoint_ip_addresses_each_item(input : ListResolverEndpointIpAddressesRequest) : ::Iterator(IpAddressResponse)
      list_resolver_endpoint_ip_addresses_pages(input).flat_map do |page|
        page.ip_addresses || ::Array(IpAddressResponse?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resolver_endpoint_ip_addresses_each_item, ListResolverEndpointIpAddressesRequest, ::Iterator(IpAddressResponse))

    def list_resolver_endpoints_pages(input : ListResolverEndpointsRequest) : ::Iterator(ListResolverEndpointsResponse)
      Paginators::ListResolverEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_resolver_endpoints_pages, ListResolverEndpointsRequest, ::Iterator(ListResolverEndpointsResponse))

    def list_resolver_endpoints_each_item(input : ListResolverEndpointsRequest) : ::Iterator(ResolverEndpoint)
      list_resolver_endpoints_pages(input).flat_map do |page|
        page.resolver_endpoints || ::Array(ResolverEndpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resolver_endpoints_each_item, ListResolverEndpointsRequest, ::Iterator(ResolverEndpoint))

    def list_resolver_query_log_config_associations_pages(input : ListResolverQueryLogConfigAssociationsRequest) : ::Iterator(ListResolverQueryLogConfigAssociationsResponse)
      Paginators::ListResolverQueryLogConfigAssociations.new(self, input)
    end

    define_kwargs_overload(:list_resolver_query_log_config_associations_pages, ListResolverQueryLogConfigAssociationsRequest, ::Iterator(ListResolverQueryLogConfigAssociationsResponse))

    def list_resolver_query_log_config_associations_each_item(input : ListResolverQueryLogConfigAssociationsRequest) : ::Iterator(ResolverQueryLogConfigAssociation)
      list_resolver_query_log_config_associations_pages(input).flat_map do |page|
        page.resolver_query_log_config_associations || ::Array(ResolverQueryLogConfigAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resolver_query_log_config_associations_each_item, ListResolverQueryLogConfigAssociationsRequest, ::Iterator(ResolverQueryLogConfigAssociation))

    def list_resolver_query_log_configs_pages(input : ListResolverQueryLogConfigsRequest) : ::Iterator(ListResolverQueryLogConfigsResponse)
      Paginators::ListResolverQueryLogConfigs.new(self, input)
    end

    define_kwargs_overload(:list_resolver_query_log_configs_pages, ListResolverQueryLogConfigsRequest, ::Iterator(ListResolverQueryLogConfigsResponse))

    def list_resolver_query_log_configs_each_item(input : ListResolverQueryLogConfigsRequest) : ::Iterator(ResolverQueryLogConfig)
      list_resolver_query_log_configs_pages(input).flat_map do |page|
        page.resolver_query_log_configs || ::Array(ResolverQueryLogConfig?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resolver_query_log_configs_each_item, ListResolverQueryLogConfigsRequest, ::Iterator(ResolverQueryLogConfig))

    def list_resolver_rule_associations_pages(input : ListResolverRuleAssociationsRequest) : ::Iterator(ListResolverRuleAssociationsResponse)
      Paginators::ListResolverRuleAssociations.new(self, input)
    end

    define_kwargs_overload(:list_resolver_rule_associations_pages, ListResolverRuleAssociationsRequest, ::Iterator(ListResolverRuleAssociationsResponse))

    def list_resolver_rule_associations_each_item(input : ListResolverRuleAssociationsRequest) : ::Iterator(ResolverRuleAssociation)
      list_resolver_rule_associations_pages(input).flat_map do |page|
        page.resolver_rule_associations || ::Array(ResolverRuleAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resolver_rule_associations_each_item, ListResolverRuleAssociationsRequest, ::Iterator(ResolverRuleAssociation))

    def list_resolver_rules_pages(input : ListResolverRulesRequest) : ::Iterator(ListResolverRulesResponse)
      Paginators::ListResolverRules.new(self, input)
    end

    define_kwargs_overload(:list_resolver_rules_pages, ListResolverRulesRequest, ::Iterator(ListResolverRulesResponse))

    def list_resolver_rules_each_item(input : ListResolverRulesRequest) : ::Iterator(ResolverRule)
      list_resolver_rules_pages(input).flat_map do |page|
        page.resolver_rules || ::Array(ResolverRule?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resolver_rules_each_item, ListResolverRulesRequest, ::Iterator(ResolverRule))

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
    OPERATIONS = {
      {name: :associate_firewall_rule_group, input: AssociateFirewallRuleGroupRequest, output: AssociateFirewallRuleGroupResponse, kind: :request},
      {name: :associate_resolver_endpoint_ip_address, input: AssociateResolverEndpointIpAddressRequest, output: AssociateResolverEndpointIpAddressResponse, kind: :request},
      {name: :associate_resolver_query_log_config, input: AssociateResolverQueryLogConfigRequest, output: AssociateResolverQueryLogConfigResponse, kind: :request},
      {name: :associate_resolver_rule, input: AssociateResolverRuleRequest, output: AssociateResolverRuleResponse, kind: :request},
      {name: :batch_create_firewall_rule, input: BatchCreateFirewallRuleRequest, output: BatchCreateFirewallRuleResponse, kind: :request},
      {name: :batch_delete_firewall_rule, input: BatchDeleteFirewallRuleRequest, output: BatchDeleteFirewallRuleResponse, kind: :request},
      {name: :batch_update_firewall_rule, input: BatchUpdateFirewallRuleRequest, output: BatchUpdateFirewallRuleResponse, kind: :request},
      {name: :create_firewall_domain_list, input: CreateFirewallDomainListRequest, output: CreateFirewallDomainListResponse, kind: :request},
      {name: :create_firewall_rule, input: CreateFirewallRuleRequest, output: CreateFirewallRuleResponse, kind: :request},
      {name: :create_firewall_rule_group, input: CreateFirewallRuleGroupRequest, output: CreateFirewallRuleGroupResponse, kind: :request},
      {name: :create_outpost_resolver, input: CreateOutpostResolverRequest, output: CreateOutpostResolverResponse, kind: :request},
      {name: :create_resolver_endpoint, input: CreateResolverEndpointRequest, output: CreateResolverEndpointResponse, kind: :request},
      {name: :create_resolver_query_log_config, input: CreateResolverQueryLogConfigRequest, output: CreateResolverQueryLogConfigResponse, kind: :request},
      {name: :create_resolver_rule, input: CreateResolverRuleRequest, output: CreateResolverRuleResponse, kind: :request},
      {name: :delete_firewall_domain_list, input: DeleteFirewallDomainListRequest, output: DeleteFirewallDomainListResponse, kind: :request},
      {name: :delete_firewall_rule, input: DeleteFirewallRuleRequest, output: DeleteFirewallRuleResponse, kind: :request},
      {name: :delete_firewall_rule_group, input: DeleteFirewallRuleGroupRequest, output: DeleteFirewallRuleGroupResponse, kind: :request},
      {name: :delete_outpost_resolver, input: DeleteOutpostResolverRequest, output: DeleteOutpostResolverResponse, kind: :request},
      {name: :delete_resolver_endpoint, input: DeleteResolverEndpointRequest, output: DeleteResolverEndpointResponse, kind: :request},
      {name: :delete_resolver_query_log_config, input: DeleteResolverQueryLogConfigRequest, output: DeleteResolverQueryLogConfigResponse, kind: :request},
      {name: :delete_resolver_rule, input: DeleteResolverRuleRequest, output: DeleteResolverRuleResponse, kind: :request},
      {name: :disassociate_firewall_rule_group, input: DisassociateFirewallRuleGroupRequest, output: DisassociateFirewallRuleGroupResponse, kind: :request},
      {name: :disassociate_resolver_endpoint_ip_address, input: DisassociateResolverEndpointIpAddressRequest, output: DisassociateResolverEndpointIpAddressResponse, kind: :request},
      {name: :disassociate_resolver_query_log_config, input: DisassociateResolverQueryLogConfigRequest, output: DisassociateResolverQueryLogConfigResponse, kind: :request},
      {name: :disassociate_resolver_rule, input: DisassociateResolverRuleRequest, output: DisassociateResolverRuleResponse, kind: :request},
      {name: :get_firewall_config, input: GetFirewallConfigRequest, output: GetFirewallConfigResponse, kind: :request},
      {name: :get_firewall_domain_list, input: GetFirewallDomainListRequest, output: GetFirewallDomainListResponse, kind: :request},
      {name: :get_firewall_rule_group, input: GetFirewallRuleGroupRequest, output: GetFirewallRuleGroupResponse, kind: :request},
      {name: :get_firewall_rule_group_association, input: GetFirewallRuleGroupAssociationRequest, output: GetFirewallRuleGroupAssociationResponse, kind: :request},
      {name: :get_firewall_rule_group_policy, input: GetFirewallRuleGroupPolicyRequest, output: GetFirewallRuleGroupPolicyResponse, kind: :request},
      {name: :get_outpost_resolver, input: GetOutpostResolverRequest, output: GetOutpostResolverResponse, kind: :request},
      {name: :get_resolver_config, input: GetResolverConfigRequest, output: GetResolverConfigResponse, kind: :request},
      {name: :get_resolver_dnssec_config, input: GetResolverDnssecConfigRequest, output: GetResolverDnssecConfigResponse, kind: :request},
      {name: :get_resolver_endpoint, input: GetResolverEndpointRequest, output: GetResolverEndpointResponse, kind: :request},
      {name: :get_resolver_query_log_config, input: GetResolverQueryLogConfigRequest, output: GetResolverQueryLogConfigResponse, kind: :request},
      {name: :get_resolver_query_log_config_association, input: GetResolverQueryLogConfigAssociationRequest, output: GetResolverQueryLogConfigAssociationResponse, kind: :request},
      {name: :get_resolver_query_log_config_policy, input: GetResolverQueryLogConfigPolicyRequest, output: GetResolverQueryLogConfigPolicyResponse, kind: :request},
      {name: :get_resolver_rule, input: GetResolverRuleRequest, output: GetResolverRuleResponse, kind: :request},
      {name: :get_resolver_rule_association, input: GetResolverRuleAssociationRequest, output: GetResolverRuleAssociationResponse, kind: :request},
      {name: :get_resolver_rule_policy, input: GetResolverRulePolicyRequest, output: GetResolverRulePolicyResponse, kind: :request},
      {name: :import_firewall_domains, input: ImportFirewallDomainsRequest, output: ImportFirewallDomainsResponse, kind: :request},
      {name: :list_firewall_configs, input: ListFirewallConfigsRequest, output: ListFirewallConfigsResponse, kind: :request},
      {name: :list_firewall_domain_lists, input: ListFirewallDomainListsRequest, output: ListFirewallDomainListsResponse, kind: :request},
      {name: :list_firewall_domains, input: ListFirewallDomainsRequest, output: ListFirewallDomainsResponse, kind: :request},
      {name: :list_firewall_rule_domains, input: ListFirewallRuleDomainsRequest, output: ListFirewallRuleDomainsResponse, kind: :request},
      {name: :list_firewall_rule_group_associations, input: ListFirewallRuleGroupAssociationsRequest, output: ListFirewallRuleGroupAssociationsResponse, kind: :request},
      {name: :list_firewall_rule_groups, input: ListFirewallRuleGroupsRequest, output: ListFirewallRuleGroupsResponse, kind: :request},
      {name: :list_firewall_rules, input: ListFirewallRulesRequest, output: ListFirewallRulesResponse, kind: :request},
      {name: :list_firewall_rule_types, input: ListFirewallRuleTypesRequest, output: ListFirewallRuleTypesResponse, kind: :request},
      {name: :list_outpost_resolvers, input: ListOutpostResolversRequest, output: ListOutpostResolversResponse, kind: :request},
      {name: :list_resolver_configs, input: ListResolverConfigsRequest, output: ListResolverConfigsResponse, kind: :request},
      {name: :list_resolver_dnssec_configs, input: ListResolverDnssecConfigsRequest, output: ListResolverDnssecConfigsResponse, kind: :request},
      {name: :list_resolver_endpoint_ip_addresses, input: ListResolverEndpointIpAddressesRequest, output: ListResolverEndpointIpAddressesResponse, kind: :request},
      {name: :list_resolver_endpoints, input: ListResolverEndpointsRequest, output: ListResolverEndpointsResponse, kind: :request},
      {name: :list_resolver_query_log_config_associations, input: ListResolverQueryLogConfigAssociationsRequest, output: ListResolverQueryLogConfigAssociationsResponse, kind: :request},
      {name: :list_resolver_query_log_configs, input: ListResolverQueryLogConfigsRequest, output: ListResolverQueryLogConfigsResponse, kind: :request},
      {name: :list_resolver_rule_associations, input: ListResolverRuleAssociationsRequest, output: ListResolverRuleAssociationsResponse, kind: :request},
      {name: :list_resolver_rules, input: ListResolverRulesRequest, output: ListResolverRulesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_firewall_rule_group_policy, input: PutFirewallRuleGroupPolicyRequest, output: PutFirewallRuleGroupPolicyResponse, kind: :request},
      {name: :put_resolver_query_log_config_policy, input: PutResolverQueryLogConfigPolicyRequest, output: PutResolverQueryLogConfigPolicyResponse, kind: :request},
      {name: :put_resolver_rule_policy, input: PutResolverRulePolicyRequest, output: PutResolverRulePolicyResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_firewall_config, input: UpdateFirewallConfigRequest, output: UpdateFirewallConfigResponse, kind: :request},
      {name: :update_firewall_domains, input: UpdateFirewallDomainsRequest, output: UpdateFirewallDomainsResponse, kind: :request},
      {name: :update_firewall_rule, input: UpdateFirewallRuleRequest, output: UpdateFirewallRuleResponse, kind: :request},
      {name: :update_firewall_rule_group_association, input: UpdateFirewallRuleGroupAssociationRequest, output: UpdateFirewallRuleGroupAssociationResponse, kind: :request},
      {name: :update_outpost_resolver, input: UpdateOutpostResolverRequest, output: UpdateOutpostResolverResponse, kind: :request},
      {name: :update_resolver_config, input: UpdateResolverConfigRequest, output: UpdateResolverConfigResponse, kind: :request},
      {name: :update_resolver_dnssec_config, input: UpdateResolverDnssecConfigRequest, output: UpdateResolverDnssecConfigResponse, kind: :request},
      {name: :update_resolver_endpoint, input: UpdateResolverEndpointRequest, output: UpdateResolverEndpointResponse, kind: :request},
      {name: :update_resolver_rule, input: UpdateResolverRuleRequest, output: UpdateResolverRuleResponse, kind: :request},
    }
  end
end
