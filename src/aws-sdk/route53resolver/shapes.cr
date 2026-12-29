require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Route53Resolver
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The current account doesn't have the IAM permissions required to perform
  # the specified Resolver operation.
  #
  # This error can also be thrown when a customer has reached the 5120
  # character limit for a 			resource policy for CloudWatch Logs.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::Action, Action,
    {Allow, "ALLOW", ""},
    {Block, "BLOCK", ""},
    {Alert, "ALERT", ""},
  )

  class AssociateFirewallRuleGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique string that identifies the request and that allows failed
    # requests to be 			retried without the risk of running the operation
    # twice. `CreatorRequestId` 			can be any unique string, for example, a
    # date/time stamp.
    member creator_request_id : ::String, "CreatorRequestId", required: true

    # **Required.**
    # The unique identifier of the firewall rule group.
    member firewall_rule_group_id : ::String, "FirewallRuleGroupId", required: true

    # **Required.**
    # The unique identifier of the VPC that you want to associate with the
    # rule group.
    member vpc_id : ::String, "VpcId", required: true

    # **Required.**
    # The setting that determines the processing order of the rule group
    # among the rule 			groups that you associate with the specified VPC.
    # DNS Firewall filters VPC traffic 			starting from the rule group with
    # the lowest numeric priority setting.
    #
    # You must specify a unique priority for each rule group that you
    # associate with a single VPC. To make it easier to insert rule groups
    # later, leave space between the numbers, for example, use 101, 200, and
    # so on. You can change the priority setting for a rule group
    # association after you create it.
    #
    # The allowed values for `Priority` are between 100 and 9900.
    member priority : ::Int32, "Priority", required: true

    # **Required.**
    # A name that lets you identify the association, to manage and use it.
    member name : ::String, "Name", required: true

    # If enabled, this setting disallows modification or removal of the
    # association, to help prevent against accidentally altering DNS
    # firewall protections. When you create the association, the default
    # setting is `DISABLED`.
    member mutation_protection : (AWS::Route53Resolver::MutationProtectionStatus | ::String), "MutationProtection", converter: AWS::Route53Resolver::Converters::MutationProtectionStatus

    # A list of the tag keys and values that you want to associate with the
    # rule group association.
    member tags : ::Array(AWS::Route53Resolver::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @creator_request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class AssociateFirewallRuleGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The association that you just created. The association has an ID that
    # you can use to 			identify it in other requests, like update and
    # delete.
    member firewall_rule_group_association : AWS::Route53Resolver::FirewallRuleGroupAssociation, "FirewallRuleGroupAssociation"

    define_shape_methods
  end

  class AssociateResolverEndpointIpAddressRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Resolver endpoint that you want to associate IP
    # addresses with.
    member resolver_endpoint_id : ::String, "ResolverEndpointId", required: true

    # **Required.**
    # Either the IPv4 address that you want to add to a Resolver endpoint or
    # a subnet ID. If you specify a subnet ID, 			Resolver chooses an IP
    # address for you from the available IPs in the specified subnet.
    member ip_address : AWS::Route53Resolver::IpAddressUpdate, "IpAddress", required: true

    define_shape_methods
  end

  class AssociateResolverEndpointIpAddressResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response to an `AssociateResolverEndpointIpAddress` request.
    member resolver_endpoint : AWS::Route53Resolver::ResolverEndpoint, "ResolverEndpoint"

    define_shape_methods
  end

  class AssociateResolverQueryLogConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the query logging configuration that you want to associate a
    # VPC with.
    member resolver_query_log_config_id : ::String, "ResolverQueryLogConfigId", required: true

    # **Required.**
    # The ID of an Amazon VPC that you want this query logging configuration
    # to log queries for.
    #
    # **Note:**
    #
    # The VPCs and the query logging configuration must be in the same
    # Region.
    member resource_id : ::String, "ResourceId", required: true

    define_shape_methods
  end

  class AssociateResolverQueryLogConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A complex type that contains settings for a specified association
    # between an Amazon VPC and a query logging configuration.
    member resolver_query_log_config_association : AWS::Route53Resolver::ResolverQueryLogConfigAssociation, "ResolverQueryLogConfigAssociation"

    define_shape_methods
  end

  class AssociateResolverRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Resolver rule that you want to associate with the VPC.
    # To list the existing Resolver rules, use
    # 			[ListResolverRules](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ListResolverRules.html).
    member resolver_rule_id : ::String, "ResolverRuleId", required: true

    # A name for the association that you're creating between a Resolver
    # rule and a VPC.
    #
    # The name can be up to 64 characters long and can contain letters (a-z,
    # A-Z), numbers (0-9), hyphens (-), underscores (_), and spaces. The
    # name cannot consist of only numbers.
    member name : ::String, "Name"

    # **Required.**
    # The ID of the VPC that you want to associate the Resolver rule with.
    member vpc_id : ::String, "VPCId", required: true

    define_shape_methods
  end

  class AssociateResolverRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the `AssociateResolverRule` request, including the
    # status of the request.
    member resolver_rule_association : AWS::Route53Resolver::ResolverRuleAssociation, "ResolverRuleAssociation"

    define_shape_methods
  end

  # The configuration for an AutoAllowlist firewall rule, which observes the
  # DNS traffic of the VPCs that use the rule group, through a rule group
  # association or a Route 53 Profile. The rule allows the domains on its
  # managed domain list. When you create the rule, DNS Firewall seeds the
  # observed domains from the look-back window of each VPC. After that, a
  # domain can be listed as observed when any DNS Firewall rule blocks a
  # query for it from a VPC that uses the rule group, including rules in
  # other rule groups, so place a rule that blocks the domains you haven't
  # approved after the AutoAllowlist rule. Place rules that block known
  # threats before the AutoAllowlist rule, because an observed domain can be
  # one that a threat protection rule blocked. DNS Firewall keeps up to
  # 10,000 domains in each status for a rule, so while a status is full, a
  # newly blocked domain might not be listed. For more information, see
  # [Considerations for Automated
  # Allowlists](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/firewall-advanced-automated-allowlists.html#firewall-advanced-automated-allowlists-considerations)
  # in the *Amazon Route 53 Developer Guide*. To review the observed
  # domains, call ListFirewallRuleDomains. To approve or deny them, call
  # UpdateFirewallDomains on the rule's managed domain list.
  #
  # An AutoAllowlist rule uses the `ALLOW` action, applies to all query
  # types, and always inspects redirection domains. You can't set `Qtype`,
  # `FirewallDomainRedirectionAction`, `BlockResponse`, or the DNS Firewall
  # Advanced settings on it. A rule group can contain one AutoAllowlist
  # rule. For an AutoAllowlist rule, set `Action` to `ALLOW`. DNS Firewall
  # rejects `BLOCK` and `ALERT`, both when you create the rule and when you
  # update it.
  #
  # A new AutoAllowlist rule has status `CREATING` while DNS Firewall reads
  # the look-back window of each VPC that uses the rule group, which can
  # take days for a rule group that thousands of VPCs use. Until the status
  # is `COMPLETE`, the observed domains and request counts are partial and
  # UpdateFirewallRule rejects the rule. You can approve, remove, and deny
  # domains while the rule is `CREATING`, except while its managed domain
  # list has status `IMPORTING`.
  class AutoAllowlistConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The look-back window, in hours, of historical DNS traffic that DNS
    # Firewall uses to seed the initial set of observed domains when you
    # create the rule. Valid values are from `1` to `168` (7 days). You
    # can't change this value after you create the rule.
    member initial_data_timeframe_hours : ::Int32, "InitialDataTimeframeHours", required: true

    # The ID of a domain list whose domains DNS Firewall copies into the
    # AutoAllowlist rule's managed domain list after you create the rule.
    # You must own the source list, and it must be in `COMPLETE` status, in
    # the same Region, and not a managed or AutoAllowlist list. DNS Firewall
    # reads the source list while the copy runs, so don't change or delete
    # it until the managed list's status is no longer `IMPORTING`. A change
    # made to the source list during the copy can be reflected in the
    # managed list, and deleting the source list fails the copy. The managed
    # list then has status `COMPLETE`, or `COMPLETE_IMPORT_FAILED` if the
    # copy failed. DNS Firewall uses this value only when you create the
    # rule.
    member import_from_firewall_domain_list_id : ::String, "ImportFromFirewallDomainListId"

    # The ID of the managed domain list that DNS Firewall creates and
    # maintains for this AutoAllowlist rule. The list is named
    # `AutoAllowlist -` followed by the rule name, cut to 64 characters, and
    # is renamed when you rename the rule. DNS Firewall returns this value
    # in responses. You can't set it.
    member auto_allowlist_firewall_domain_list_id : ::String, "AutoAllowlistFirewallDomainListId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::AutodefinedReverseFlag, AutodefinedReverseFlag,
    {Enable, "ENABLE", ""},
    {Disable, "DISABLE", ""},
    {UseLocalResourceSetting, "USE_LOCAL_RESOURCE_SETTING", ""},
  )

  # An error that occurred while creating a firewall rule in a batch
  # operation.
  class BatchCreateFirewallRuleError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The firewall rule entry that caused the error.
    member firewall_rule : AWS::Route53Resolver::CreateFirewallRuleEntry, "FirewallRule"

    # The error code for the failure.
    member code : ::String, "Code"

    # A message that provides details about the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  class BatchCreateFirewallRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of firewall rules to create.
    member create_firewall_rule_entries : ::Array(AWS::Route53Resolver::CreateFirewallRuleEntry), "CreateFirewallRuleEntries", required: true

    define_shape_methods
  end

  class BatchCreateFirewallRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The firewall rules that were successfully created by the request.
    member created_firewall_rules : ::Array(AWS::Route53Resolver::FirewallRule), "CreatedFirewallRules"

    # A list of errors that occurred while creating the firewall rules.
    member create_errors : ::Array(AWS::Route53Resolver::BatchCreateFirewallRuleError), "CreateErrors"

    define_shape_methods
  end

  # An error that occurred while deleting a firewall rule in a batch
  # operation.
  class BatchDeleteFirewallRuleError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The firewall rule entry that caused the error.
    member firewall_rule : AWS::Route53Resolver::DeleteFirewallRuleEntry, "FirewallRule"

    # The error code for the failure.
    member code : ::String, "Code"

    # A message that provides details about the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  class BatchDeleteFirewallRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of firewall rules to delete.
    member delete_firewall_rule_entries : ::Array(AWS::Route53Resolver::DeleteFirewallRuleEntry), "DeleteFirewallRuleEntries", required: true

    define_shape_methods
  end

  class BatchDeleteFirewallRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The firewall rules that were successfully deleted by the request.
    member deleted_firewall_rules : ::Array(AWS::Route53Resolver::FirewallRule), "DeletedFirewallRules"

    # A list of errors that occurred while deleting the firewall rules.
    member delete_errors : ::Array(AWS::Route53Resolver::BatchDeleteFirewallRuleError), "DeleteErrors"

    define_shape_methods
  end

  # An error that occurred while updating a firewall rule in a batch
  # operation.
  class BatchUpdateFirewallRuleError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The firewall rule entry that caused the error.
    member firewall_rule : AWS::Route53Resolver::UpdateFirewallRuleEntry, "FirewallRule"

    # The error code for the failure.
    member code : ::String, "Code"

    # A message that provides details about the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  class BatchUpdateFirewallRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of firewall rules to update.
    member update_firewall_rule_entries : ::Array(AWS::Route53Resolver::UpdateFirewallRuleEntry), "UpdateFirewallRuleEntries", required: true

    define_shape_methods
  end

  class BatchUpdateFirewallRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The firewall rules that were successfully updated by the request.
    member updated_firewall_rules : ::Array(AWS::Route53Resolver::FirewallRule), "UpdatedFirewallRules"

    # A list of errors that occurred while updating the firewall rules.
    member update_errors : ::Array(AWS::Route53Resolver::BatchUpdateFirewallRuleError), "UpdateErrors"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::BlockOverrideDnsType, BlockOverrideDnsType,
    {Cname, "CNAME", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::BlockResponse, BlockResponse,
    {Nodata, "NODATA", ""},
    {Nxdomain, "NXDOMAIN", ""},
    {Override, "OVERRIDE", ""},
  )

  # The confidence threshold for a DNS Firewall Advanced rule. One of:
  #
  # - `LOW` — Provides the highest detection rate for threats, but also
  #   increases false positives.
  # - `MEDIUM` — Provides a balance between detecting threats and false
  #   positives.
  # - `HIGH` — Detects only the most well-corroborated threats with a low
  #   rate of false positives.
  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::ConfidenceThreshold, ConfidenceThreshold,
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested state transition isn't valid. For example, you can't
  # delete a firewall 			domain list if it is in the process of being
  # deleted, or you can't import domains into a 			domain list that is in
  # the process of being deleted.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateFirewallDomainListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique string that identifies the request and that allows you to
    # retry failed requests 			without the risk of running the operation
    # twice. `CreatorRequestId` can be 			any unique string, for example, a
    # date/time stamp.
    member creator_request_id : ::String, "CreatorRequestId", required: true

    # **Required.**
    # A name that lets you identify the domain list to manage and use it.
    member name : ::String, "Name", required: true

    # A list of the tag keys and values that you want to associate with the
    # domain list.
    member tags : ::Array(AWS::Route53Resolver::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @creator_request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateFirewallDomainListResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The domain list that you just created.
    member firewall_domain_list : AWS::Route53Resolver::FirewallDomainList, "FirewallDomainList"

    define_shape_methods
  end

  # The details for creating a single firewall rule in a batch operation.
  class CreateFirewallRuleEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique string that identifies the request and that allows you to
    # retry failed requests without the risk of running the operation twice.
    # `CreatorRequestId` can be any unique string, for example, a date/time
    # stamp.
    member creator_request_id : ::String, "CreatorRequestId", required: true

    # **Required.**
    # The unique identifier of the firewall rule group where you want to
    # create the rule.
    member firewall_rule_group_id : ::String, "FirewallRuleGroupId", required: true

    # **Required.**
    # The setting that determines the processing order of the rule in the
    # rule group. DNS Firewall processes the rules in a rule group by order
    # of priority, starting from the lowest setting.
    member priority : ::Int32, "Priority", required: true

    # **Required.**
    # The action that DNS Firewall should take on a DNS query when it
    # matches one of the domains in the rule's domain list, or a threat in a
    # DNS Firewall Advanced rule:
    #
    # - `ALLOW` - Permit the request to go through. Not available for DNS
    #   Firewall Advanced rules.
    # - `ALERT` - Permit the request and send metrics and logs to
    #   CloudWatch.
    # - `BLOCK` - Disallow the request. This option requires additional
    #   details in the rule's `BlockResponse`.
    member action : (AWS::Route53Resolver::Action | ::String), "Action", converter: AWS::Route53Resolver::Converters::Action, required: true

    # **Required.**
    # A name that lets you identify the rule in the rule group.
    member name : ::String, "Name", required: true

    # The ID of the domain list that you want to use in the rule. This
    # setting is mutually exclusive with `DnsThreatProtection` and
    # `FirewallRuleType`.
    member firewall_domain_list_id : ::String, "FirewallDomainListId"

    # The way that you want DNS Firewall to block the request, used with the
    # rule action setting `BLOCK`.
    #
    # - `NODATA` - Respond indicating that the query was successful, but no
    #   response is available for it.
    # - `NXDOMAIN` - Respond indicating that the domain name that's in the
    #   query doesn't exist.
    # - `OVERRIDE` - Provide a custom override in the response. This option
    #   requires custom handling details in the rule's `BlockOverride*`
    #   settings.
    member block_response : (AWS::Route53Resolver::BlockResponse | ::String), "BlockResponse", converter: AWS::Route53Resolver::Converters::BlockResponse

    # The custom DNS record to send back in response to the query. Used for
    # the rule action `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    member block_override_domain : ::String, "BlockOverrideDomain"

    # The DNS record's type. This determines the format of the record value
    # that you provided in `BlockOverrideDomain`. Used for the rule action
    # `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    member block_override_dns_type : (AWS::Route53Resolver::BlockOverrideDnsType | ::String), "BlockOverrideDnsType", converter: AWS::Route53Resolver::Converters::BlockOverrideDnsType

    # The recommended amount of time, in seconds, for the DNS resolver or
    # web browser to cache the provided override record. Used for the rule
    # action `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    #
    # This setting is required if the `BlockResponse` setting is `OVERRIDE`.
    member block_override_ttl : ::Int32, "BlockOverrideTtl"

    # How you want the rule to evaluate DNS redirection in the DNS
    # redirection chain, such as CNAME or DNAME.
    #
    # `INSPECT_REDIRECTION_DOMAIN`: (Default) inspects all domains in the
    # redirection chain. The individual domains in the redirection chain
    # must be added to the domain list.
    #
    # `TRUST_REDIRECTION_DOMAIN`: Inspects only the first domain in the
    # redirection chain. You don't need to add the subsequent domains in the
    # redirection list to the domain list.
    #
    # You can't set this value on an AutoAllowlist rule, which always
    # inspects the redirection chain.
    member firewall_domain_redirection_action : (AWS::Route53Resolver::FirewallDomainRedirectionAction | ::String), "FirewallDomainRedirectionAction", converter: AWS::Route53Resolver::Converters::FirewallDomainRedirectionAction

    # The DNS query type you want the rule to evaluate. Allowed values are:
    #
    # - A: Returns an IPv4 address.
    # - AAAA: Returns an IPv6 address.
    # - CAA: Restricts CAs that can create SSL/TLS certifications for the
    #   domain.
    # - CNAME: Returns another domain name.
    # - DS: Record that identifies the DNSSEC signing key of a delegated
    #   zone.
    # - MX: Specifies mail servers.
    # - NAPTR: Regular-expression-based rewriting of domain names.
    # - NS: Authoritative name servers.
    # - PTR: Maps an IP address to a domain name.
    # - SOA: Start of authority record for the zone.
    # - SPF: Lists the servers authorized to send emails from a domain.
    # - SRV: Application specific values that identify servers.
    # - TXT: Verifies email senders and application-specific values.
    # - A query type you define by using the DNS type ID, for example 28 for
    #   AAAA. The values must be defined as TYPENUMBER, where the NUMBER can
    #   be 1-65534, for example, TYPE28. For more information, see [List of
    #   DNS record
    #   types](https://en.wikipedia.org/wiki/List_of_DNS_record_types).
    #
    # You can't set `Qtype` on an AutoAllowlist rule, because the rule
    # applies to all query types.
    member qtype : ::String, "Qtype"

    # The type of the DNS Firewall Advanced rule. This setting is mutually
    # exclusive with `FirewallDomainListId` and `FirewallRuleType`. Valid
    # values are:
    #
    # - `DGA`: Domain generation algorithms detection. DGAs are used by
    #   attackers to generate a large number of domains to launch malware
    #   attacks.
    # - `DNS_TUNNELING`: DNS tunneling detection. DNS tunneling is used by
    #   attackers to exfiltrate data from the client by using the DNS tunnel
    #   without making a network connection to the client.
    # - `DICTIONARY_DGA`: Dictionary-based domain generation algorithms
    #   detection. Dictionary DGAs use wordlists to generate domains that
    #   appear more legitimate, making them harder to detect than
    #   traditional DGAs.
    member dns_threat_protection : (AWS::Route53Resolver::DnsThreatProtection | ::String), "DnsThreatProtection", converter: AWS::Route53Resolver::Converters::DnsThreatProtection

    # The confidence threshold for DNS Firewall Advanced. You must provide
    # this value when you create or update a DNS Firewall Advanced rule. The
    # confidence level values mean:
    #
    # - `LOW`: Provides the highest detection rate for threats, but also
    #   increases false positives.
    # - `MEDIUM`: Provides a balance between detecting threats and false
    #   positives.
    # - `HIGH`: Detects only the most well corroborated threats with a low
    #   rate of false positives.
    member confidence_threshold : (AWS::Route53Resolver::ConfidenceThreshold | ::String), "ConfidenceThreshold", converter: AWS::Route53Resolver::Converters::ConfidenceThreshold

    # The rule type configuration for the firewall rule. This is a tagged
    # union — set exactly one of its members. This setting is mutually
    # exclusive with the top-level `FirewallDomainListId` and
    # `DnsThreatProtection` fields. Use one of:
    #
    # - `FirewallAdvancedContentCategory` — match an Amazon Web
    #   Services-managed content category (for example,
    #   `VIOLENCE_AND_HATE_SPEECH`).
    # - `FirewallAdvancedThreatCategory` — match an Amazon Web
    #   Services-managed advanced threat category (for example, `PHISHING`).
    # - `DnsThreatProtection` — match a built-in DNS Firewall Advanced
    #   threat detector (`DGA`, `DNS_TUNNELING`, or `DICTIONARY_DGA`).
    # - `PartnerThreatProtection` — match a third-party threat feed
    #   delivered through Amazon Web Services Marketplace. The selected
    #   partner must be an active subscription on the calling account.
    # - `AutoAllowlist` — observe the DNS traffic of the VPCs that use the
    #   rule group, through a rule group association or a Route 53 Profile,
    #   and allow the domains that you approve. See AutoAllowlistConfig.
    #
    # To enumerate the values supported in your account, call
    # ListFirewallRuleTypes.
    member firewall_rule_type : AWS::Route53Resolver::FirewallRuleType, "FirewallRuleType"

    define_shape_methods
  end

  class CreateFirewallRuleGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique string defined by you to identify the request. This allows
    # you to retry failed 			requests without the risk of running the
    # operation twice. This can be any unique string, 			for example, a
    # timestamp.
    member creator_request_id : ::String, "CreatorRequestId", required: true

    # **Required.**
    # A name that lets you identify the rule group, to manage and use it.
    member name : ::String, "Name", required: true

    # A list of the tag keys and values that you want to associate with the
    # rule group.
    member tags : ::Array(AWS::Route53Resolver::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @creator_request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateFirewallRuleGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A collection of rules used to filter DNS network traffic.
    member firewall_rule_group : AWS::Route53Resolver::FirewallRuleGroup, "FirewallRuleGroup"

    define_shape_methods
  end

  class CreateFirewallRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique string that identifies the request and that allows you to
    # retry failed requests 			without the risk of running the operation
    # twice. `CreatorRequestId` can be 			any unique string, for example, a
    # date/time stamp.
    member creator_request_id : ::String, "CreatorRequestId", required: true

    # **Required.**
    # The unique identifier of the firewall rule group where you want to
    # create the rule.
    member firewall_rule_group_id : ::String, "FirewallRuleGroupId", required: true

    # The ID of the domain list that you want to use in the rule. Can't be
    # used together with `DnsThreatProtecton`.
    member firewall_domain_list_id : ::String, "FirewallDomainListId"

    # **Required.**
    # The setting that determines the processing order of the rule in the
    # rule group. DNS Firewall processes the rules in a rule group by order
    # of priority, starting from the lowest setting.
    #
    # You must specify a unique priority for each rule in a rule group. To
    # make it easier to insert rules later, leave space between the numbers,
    # for example, use 100, 200, and so on. You can change the priority
    # setting for the rules in a rule group at any time.
    member priority : ::Int32, "Priority", required: true

    # **Required.**
    # The action that DNS Firewall should take on a DNS query when it
    # matches one of the domains in the rule's domain list, or a threat in a
    # DNS Firewall Advanced rule:
    #
    # - `ALLOW` - Permit the request to go through. Not available for DNS
    #   Firewall Advanced rules.
    # - `ALERT` - Permit the request and send metrics and logs to Cloud
    #   Watch.
    # - `BLOCK` - Disallow the request. This option requires additional
    #   details in the rule's `BlockResponse`.
    member action : (AWS::Route53Resolver::Action | ::String), "Action", converter: AWS::Route53Resolver::Converters::Action, required: true

    # The way that you want DNS Firewall to block the request, used with the
    # rule action 			setting `BLOCK`.
    #
    # - `NODATA` - Respond indicating that the query was successful, but no
    #   response is available for it.
    # - `NXDOMAIN` - Respond indicating that the domain name that's in the
    #   query doesn't exist.
    # - `OVERRIDE` - Provide a custom override in the response. This option
    #   requires custom handling details in the rule's `BlockOverride*`
    #   settings.
    #
    # This setting is required if the rule action setting is `BLOCK`.
    member block_response : (AWS::Route53Resolver::BlockResponse | ::String), "BlockResponse", converter: AWS::Route53Resolver::Converters::BlockResponse

    # The custom DNS record to send back in response to the query. Used for
    # the rule action `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    #
    # This setting is required if the `BlockResponse` setting is `OVERRIDE`.
    member block_override_domain : ::String, "BlockOverrideDomain"

    # The DNS record's type. This determines the format of the record value
    # that you provided in `BlockOverrideDomain`. Used for the rule action
    # `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    #
    # This setting is required if the `BlockResponse` setting is `OVERRIDE`.
    member block_override_dns_type : (AWS::Route53Resolver::BlockOverrideDnsType | ::String), "BlockOverrideDnsType", converter: AWS::Route53Resolver::Converters::BlockOverrideDnsType

    # The recommended amount of time, in seconds, for the DNS resolver or
    # web browser to cache the provided override record. Used for the rule
    # action `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    #
    # This setting is required if the `BlockResponse` setting is `OVERRIDE`.
    member block_override_ttl : ::Int32, "BlockOverrideTtl"

    # **Required.**
    # A name that lets you identify the rule in the rule group.
    member name : ::String, "Name", required: true

    # How you want the the rule to evaluate DNS redirection in the DNS
    # redirection chain, such as CNAME or DNAME.
    #
    # `INSPECT_REDIRECTION_DOMAIN`: (Default) inspects all domains in the
    # redirection chain. The individual domains in the redirection chain
    # must be 			added to the domain list.
    #
    # `TRUST_REDIRECTION_DOMAIN`: Inspects only the first domain in the
    # redirection chain. You don't need to add the subsequent domains in the
    # domain in the redirection list to 			the domain list.
    #
    # You can't set this value on an AutoAllowlist rule, which always
    # inspects the redirection chain.
    member firewall_domain_redirection_action : (AWS::Route53Resolver::FirewallDomainRedirectionAction | ::String), "FirewallDomainRedirectionAction", converter: AWS::Route53Resolver::Converters::FirewallDomainRedirectionAction

    # The DNS query type you want the rule to evaluate. Allowed values are;
    #
    # - A: Returns an IPv4 address.
    # - AAAA: Returns an Ipv6 address.
    # - CAA: Restricts CAs that can create SSL/TLS certifications for the
    #   domain.
    # - CNAME: Returns another domain name.
    # - DS: Record that identifies the DNSSEC signing key of a delegated
    #   zone.
    # - MX: Specifies mail servers.
    # - NAPTR: Regular-expression-based rewriting of domain names.
    # - NS: Authoritative name servers.
    # - PTR: Maps an IP address to a domain name.
    # - SOA: Start of authority record for the zone.
    # - SPF: Lists the servers authorized to send emails from a domain.
    # - SRV: Application specific values that identify servers.
    # - TXT: Verifies email senders and application-specific values.
    # - A query type you define by using the DNS type ID, for example 28 for
    #   AAAA. The values must be defined as TYPENUMBER, where the NUMBER can
    #   be 1-65534, for example, TYPE28. For more information, see [List of
    #   DNS record
    #   types](https://en.wikipedia.org/wiki/List_of_DNS_record_types).
    #
    # You can't set `Qtype` on an AutoAllowlist rule, because the rule
    # applies to all query types.
    member qtype : ::String, "Qtype"

    # The type of the DNS Firewall Advanced rule. This setting is mutually
    # exclusive with `FirewallDomainListId` and `FirewallRuleType`. Valid
    # values are:
    #
    # - `DGA`: Domain generation algorithms detection. DGAs are used by
    #   attackers to generate a large number of domains to launch malware
    #   attacks.
    # - `DNS_TUNNELING`: DNS tunneling detection. DNS tunneling is used by
    #   attackers to exfiltrate data from the client by using the DNS tunnel
    #   without making a network connection to the client.
    # - `DICTIONARY_DGA`: Dictionary-based domain generation algorithms
    #   detection. Dictionary DGAs use wordlists to generate domains that
    #   appear more legitimate, making them harder to detect than
    #   traditional DGAs.
    member dns_threat_protection : (AWS::Route53Resolver::DnsThreatProtection | ::String), "DnsThreatProtection", converter: AWS::Route53Resolver::Converters::DnsThreatProtection

    # The confidence threshold for DNS Firewall Advanced. You must provide
    # this value when you create a DNS Firewall Advanced rule. The
    # confidence 			level values mean:
    #
    # - `LOW`: Provides the highest detection rate for threats, but also
    #   increases false positives.
    # - `MEDIUM`: Provides a balance between detecting threats and false
    #   positives.
    # - `HIGH`: Detects only the most well corroborated threats with a low
    #   rate of false positives.
    member confidence_threshold : (AWS::Route53Resolver::ConfidenceThreshold | ::String), "ConfidenceThreshold", converter: AWS::Route53Resolver::Converters::ConfidenceThreshold

    # The rule type configuration for the firewall rule. This is a tagged
    # union — set exactly one of its members. This setting is mutually
    # exclusive with the top-level `FirewallDomainListId` and
    # `DnsThreatProtection` fields. Use one of:
    #
    # - `FirewallAdvancedContentCategory` — match an Amazon Web
    #   Services-managed content category (for example,
    #   `VIOLENCE_AND_HATE_SPEECH`).
    # - `FirewallAdvancedThreatCategory` — match an Amazon Web
    #   Services-managed advanced threat category (for example, `PHISHING`).
    # - `DnsThreatProtection` — match a built-in DNS Firewall Advanced
    #   threat detector (`DGA`, `DNS_TUNNELING`, or `DICTIONARY_DGA`).
    # - `PartnerThreatProtection` — match a third-party threat feed
    #   delivered through Amazon Web Services Marketplace. The selected
    #   partner must be an active subscription on the calling account.
    # - `AutoAllowlist` — observe the DNS traffic of the VPCs that use the
    #   rule group, through a rule group association or a Route 53 Profile,
    #   and allow the domains that you approve. See AutoAllowlistConfig.
    #
    # To enumerate the values supported in your account, call
    # ListFirewallRuleTypes.
    member firewall_rule_type : AWS::Route53Resolver::FirewallRuleType, "FirewallRuleType"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @creator_request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateFirewallRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The firewall rule that you just created.
    member firewall_rule : AWS::Route53Resolver::FirewallRule, "FirewallRule"

    define_shape_methods
  end

  class CreateOutpostResolverRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique string that identifies the request 		and that allows failed
    # requests to be retried without the risk of running the operation
    # twice.
    #
    # `CreatorRequestId` can be any unique string, for example, a date/time
    # stamp.
    member creator_request_id : ::String, "CreatorRequestId", required: true

    # **Required.**
    # A friendly name that lets you easily find a configuration in the
    # 		Resolver dashboard in the Route 53 console.
    member name : ::String, "Name", required: true

    # Number of Amazon EC2 instances for the 		Resolver on Outpost. 		The
    # default and minimal value is 4.
    member instance_count : ::Int32, "InstanceCount"

    # **Required.**
    # The Amazon EC2 instance type. If you specify this, you must also
    # specify a value for the `OutpostArn`.
    member preferred_instance_type : ::String, "PreferredInstanceType", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Outpost. If you specify this,
    # you must also specify a value for the `PreferredInstanceType`.
    member outpost_arn : ::String, "OutpostArn", required: true

    # A string that helps identify the Route 53 Resolvers on Outpost.
    member tags : ::Array(AWS::Route53Resolver::Tag), "Tags"

    define_shape_methods
  end

  class CreateOutpostResolverResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the `CreateOutpostResolver` 		request, including the
    # status of the request.
    member outpost_resolver : AWS::Route53Resolver::OutpostResolver, "OutpostResolver"

    define_shape_methods
  end

  class CreateResolverEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique string that identifies the request and that allows failed
    # requests to be retried 			without the risk of running the operation
    # twice. `CreatorRequestId` can be 			any unique string, for example, a
    # date/time stamp.
    member creator_request_id : ::String, "CreatorRequestId", required: true

    # A friendly name that lets you easily find a configuration in the
    # Resolver dashboard in the Route 53 console.
    member name : ::String, "Name"

    # **Required.**
    # The ID of one or more security groups that you want to use to control
    # access to this VPC. The security group that you specify 			must
    # include one or more inbound rules (for inbound Resolver endpoints) or
    # outbound rules (for outbound Resolver endpoints). 			Inbound and
    # outbound rules must allow TCP and UDP access. For inbound access, open
    # port 53. For outbound access, open the port 			that you're using for
    # DNS queries on your network.
    #
    # Some security group rules will cause your connection to be tracked.
    # For outbound resolver endpoint, it can potentially impact the
    # 			maximum queries per second from outbound endpoint to your target
    # name server. For inbound resolver endpoint, it can bring down the
    # overall maximum queries per second per IP address to as low as 1500.
    # 			To avoid connection tracking caused by security group, see
    # 			[Untracked
    # connections](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/security-group-connection-tracking.html#untracked-connectionsl).
    member security_group_ids : ::Array(::String), "SecurityGroupIds", required: true

    # **Required.**
    # Specify the applicable value:
    #
    # - `INBOUND`: Resolver forwards DNS queries to the DNS service for a
    #   VPC from your network.
    # - `OUTBOUND`: Resolver forwards DNS queries from the DNS service for a
    #   VPC to your network.
    # - `INBOUND_DELEGATION`: Resolver delegates queries to Route 53 private
    #   hosted zones from your network.
    member direction : (AWS::Route53Resolver::ResolverEndpointDirection | ::String), "Direction", converter: AWS::Route53Resolver::Converters::ResolverEndpointDirection, required: true

    # **Required.**
    # The subnets and IP addresses in your VPC that DNS queries originate
    # from (for outbound endpoints) or that you forward 			DNS queries to
    # (for inbound endpoints). The subnet ID uniquely identifies a VPC.
    #
    # **Note:**
    #
    # Even though the minimum is 1, Route 53 requires that you create at
    # least two.
    #
    # We recommend using [VPC Resolver on
    # Outposts](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/outpost-resolver-getting-started.html)
    # to create endpoints on Outposts Racks.
    #
    # **Important:**
    #
    # Outposts subnets with [Local Network Interface
    # (LNI)](https://docs.aws.amazon.com/outposts/latest/server-userguide/local-network-interface.html)
    # enabled are not compatible with Route 53 Resolver endpoints. If you
    # enable LNI on a subnet that contains Route 53 Resolver endpoint
    # elastic network interfaces (ENIs), those ENIs will stop functioning.
    # For more information, see [Subnet compatibility for Resolver
    # endpoints](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/best-practices-resolver.html#best-practices-resolver-subnet-compatibility)
    # in the *Amazon Route 53 Developer Guide*.
    member ip_addresses : ::Array(AWS::Route53Resolver::IpAddressRequest), "IpAddresses", required: true

    # The Amazon Resource Name (ARN) of the Outpost. If you specify this,
    # you must also specify a 			value for the `PreferredInstanceType`.
    member outpost_arn : ::String, "OutpostArn"

    # The instance type. If you specify this, you must also specify a value
    # for the `OutpostArn`.
    member preferred_instance_type : ::String, "PreferredInstanceType"

    # A list of the tag keys and values that you want to associate with the
    # endpoint.
    member tags : ::Array(AWS::Route53Resolver::Tag), "Tags"

    # For the endpoint type you can choose either IPv4, IPv6, or dual-stack.
    # 			A dual-stack endpoint means that it will resolve via both IPv4 and
    # IPv6. This 			endpoint type is applied to all IP addresses.
    member resolver_endpoint_type : (AWS::Route53Resolver::ResolverEndpointType | ::String), "ResolverEndpointType", converter: AWS::Route53Resolver::Converters::ResolverEndpointType

    # The protocols you want to use for the endpoint. DoH-FIPS is applicable
    # for default inbound endpoints only.
    #
    # For a default inbound endpoint you can apply the protocols as follows:
    #
    # - Do53 and DoH in combination.
    # - Do53 and DoH-FIPS in combination.
    # - Do53 alone.
    # - DoH alone.
    # - DoH-FIPS alone.
    # - None, which is treated as Do53.
    #
    # For a delegation inbound endpoint you can use Do53 only.
    #
    # For an outbound endpoint you can apply the protocols as follows:
    #
    # - Do53 and DoH in combination.
    # - Do53 alone.
    # - DoH alone.
    # - None, which is treated as Do53.
    member protocols : ::Array((AWS::Route53Resolver::Protocol | ::String)), "Protocols", converter: ::JSON::ArrayConverter(AWS::Route53Resolver::Converters::Protocol)

    # Specifies whether RNI enhanced metrics are enabled for the Resolver
    # endpoints. 		When set to true, one-minute granular metrics are
    # published in CloudWatch for each RNI associated with this endpoint.
    # 		When set to false, metrics are not published. Default is false.
    #
    # **Note:**
    #
    # Standard CloudWatch pricing and charges are applied for using the
    # Route 53 Resolver 	endpoint RNI enhanced metrics. For more
    # information, see [Detailed
    # metrics](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/monitoring-resolver-with-cloudwatch.html).
    member rni_enhanced_metrics_enabled : ::Bool, "RniEnhancedMetricsEnabled"

    # Specifies whether target name server metrics are enabled for the
    # outbound Resolver endpoints. 		When set to true, one-minute granular
    # metrics are published in CloudWatch for each target name server
    # associated with this endpoint. 		When set to false, metrics are not
    # published. Default is false. This is not supported for inbound
    # Resolver endpoints.
    #
    # **Note:**
    #
    # Standard CloudWatch pricing and charges are applied for using the
    # Route 53 Resolver 	endpoint target name server metrics. For more
    # information, see [Detailed
    # metrics](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/monitoring-resolver-with-cloudwatch.html).
    member target_name_server_metrics_enabled : ::Bool, "TargetNameServerMetricsEnabled"

    # Specifies whether DNS64 is enabled for the inbound Resolver endpoint.
    # When set to `true`, Route 53 Resolver 			synthesizes AAAA (IPv6)
    # records for IPv4-only services by prepending the `64:ff9b::/96` prefix
    # to the IPv4 address. 			This enables IPv6-only clients that send
    # queries through the inbound endpoint to reach IPv4-only services.
    # 			DNS64 works with NAT64 to provide complete IPv6-to-IPv4
    # translation. Default is false.
    member dns64_enabled : ::Bool, "Dns64Enabled"

    # Specifies whether IPv6 internet access is enabled for the outbound
    # Resolver endpoint. When set to `true`, 			the endpoint elastic network
    # interfaces (ENIs) can forward DNS queries to public IPv6 targets
    # through an internet gateway. 			Default is false.
    #
    # **Important:**
    #
    # When you enable IPv6 internet access, use network controls like
    # security groups, NACLs, or egress-only internet gateways 				to
    # protect the endpoint ENIs from unsolicited ingress traffic. Be aware
    # that some network controls can affect DNS query 				throughput due to
    # connection tracking. For more information, see 				[Amazon EC2
    # security group connection
    # tracking](https://docs.aws.amazon.com/ec2/latest/userguide/security-group-connection-tracking.html)
    # 				and [Resolver endpoint
    # scaling](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/best-practices-resolver-endpoint-scaling.html).
    member ipv6_internet_access_enabled : ::Bool, "Ipv6InternetAccessEnabled"

    define_shape_methods
  end

  class CreateResolverEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the `CreateResolverEndpoint` request, including the
    # status of the request.
    member resolver_endpoint : AWS::Route53Resolver::ResolverEndpoint, "ResolverEndpoint"

    define_shape_methods
  end

  class CreateResolverQueryLogConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name that you want to give the query logging configuration.
    member name : ::String, "Name", required: true

    # **Required.**
    # The ARN of the resource that you want Resolver to send query logs. You
    # can send query logs to an S3 bucket, a CloudWatch Logs log group,
    # 			or a Kinesis Data Firehose delivery stream. Examples of valid
    # values include the following:
    #
    # - **S3 bucket**: `arn:aws:s3:::amzn-s3-demo-bucket` You can optionally
    #   append a file prefix to the end of the ARN.
    #   `arn:aws:s3:::amzn-s3-demo-bucket/development/`
    # - **CloudWatch Logs log group**:
    #   `arn:aws:logs:us-west-1:123456789012:log-group:/mystack-testgroup-12ABC1AB12A1:*`
    # - **Kinesis Data Firehose delivery stream**:
    #   `arn:aws:kinesis:us-east-2:0123456789:stream/my_stream_name`
    member destination_arn : ::String, "DestinationArn", required: true

    # **Required.**
    # A unique string that identifies the request and that allows failed
    # requests to be retried 			without the risk of running the operation
    # twice. `CreatorRequestId` can be 			any unique string, for example, a
    # date/time stamp.
    member creator_request_id : ::String, "CreatorRequestId", required: true

    # A list of the tag keys and values that you want to associate with the
    # query logging configuration.
    member tags : ::Array(AWS::Route53Resolver::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @creator_request_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateResolverQueryLogConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the `CreateResolverQueryLogConfig` request,
    # including the status of the request.
    member resolver_query_log_config : AWS::Route53Resolver::ResolverQueryLogConfig, "ResolverQueryLogConfig"

    define_shape_methods
  end

  class CreateResolverRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique string that identifies the request and that allows failed
    # requests to be retried 			without the risk of running the operation
    # twice. `CreatorRequestId` can be 			any unique string, for example, a
    # date/time stamp.
    member creator_request_id : ::String, "CreatorRequestId", required: true

    # A friendly name that lets you easily find a rule in the Resolver
    # dashboard in the Route 53 console.
    #
    # The name can be up to 64 characters long and can contain letters (a-z,
    # A-Z), numbers (0-9), hyphens (-), underscores (_), and spaces. The
    # name cannot consist of only numbers.
    member name : ::String, "Name"

    # **Required.**
    # When you want to forward DNS queries for specified domain name to
    # resolvers on your network, specify `FORWARD` or `DELEGATE`.
    #
    # When you have a forwarding rule to forward DNS queries for a domain to
    # your network and you want Resolver to process queries for 			a
    # subdomain of that domain, specify `SYSTEM`.
    #
    # For example, to forward DNS queries for example.com to resolvers on
    # your network, you create a rule and specify `FORWARD` 			for
    # `RuleType`. To then have Resolver process queries for
    # apex.example.com, you create a rule and specify 			`SYSTEM` for
    # `RuleType`.
    #
    # Currently, only Resolver can create rules that have a value of
    # `RECURSIVE` for `RuleType`.
    member rule_type : (AWS::Route53Resolver::RuleTypeOption | ::String), "RuleType", converter: AWS::Route53Resolver::Converters::RuleTypeOption, required: true

    # DNS queries for this domain name are forwarded to the IP addresses
    # that you specify in `TargetIps`. If a query matches 			multiple
    # Resolver rules (example.com and www.example.com), outbound DNS queries
    # are routed using the Resolver rule that contains 			the most specific
    # domain name (www.example.com).
    member domain_name : ::String, "DomainName"

    # The IPs that you want Resolver to forward DNS queries to. You can
    # specify either Ipv4 or Ipv6 addresses but not both in the same rule.
    # Separate IP addresses with a space.
    #
    # `TargetIps` is available only when the value of `Rule type` is
    # `FORWARD`. 			You should not provide TargetIps when the Rule type is
    # `DELEGATE`.
    #
    # **Note:**
    #
    # when creating a DELEGATE rule, you must not provide the `TargetIps`
    # parameter. If you provide the `TargetIps`, 			you may receive an ERROR
    # message similar to "Delegate resolver rules need to specify a
    # nameserver name". 			This error means you should not provide
    # `TargetIps`.
    member target_ips : ::Array(AWS::Route53Resolver::TargetAddress), "TargetIps"

    # The ID of the outbound Resolver endpoint that you want to use to route
    # DNS queries to the IP addresses that you specify 			in `TargetIps`.
    member resolver_endpoint_id : ::String, "ResolverEndpointId"

    # A list of the tag keys and values that you want to associate with the
    # endpoint.
    member tags : ::Array(AWS::Route53Resolver::Tag), "Tags"

    # DNS queries with the delegation records that match this domain name
    # are forwarded to the resolvers on your 			network.
    member delegation_record : ::String, "DelegationRecord"

    define_shape_methods
  end

  class CreateResolverRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the `CreateResolverRule` request, including the
    # status of the request.
    member resolver_rule : AWS::Route53Resolver::ResolverRule, "ResolverRule"

    define_shape_methods
  end

  class DeleteFirewallDomainListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the domain list that you want to delete.
    member firewall_domain_list_id : ::String, "FirewallDomainListId", required: true

    define_shape_methods
  end

  class DeleteFirewallDomainListResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The domain list that you just deleted.
    member firewall_domain_list : AWS::Route53Resolver::FirewallDomainList, "FirewallDomainList"

    define_shape_methods
  end

  # The details for deleting a single firewall rule in a batch operation.
  class DeleteFirewallRuleEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the firewall rule group for the rule.
    member firewall_rule_group_id : ::String, "FirewallRuleGroupId", required: true

    # The ID of the domain list that's used in the rule.
    member firewall_domain_list_id : ::String, "FirewallDomainListId"

    # The ID of the DNS Firewall Advanced rule.
    member firewall_threat_protection_id : ::String, "FirewallThreatProtectionId"

    # The DNS query type that the rule evaluates.
    member qtype : ::String, "Qtype"

    define_shape_methods
  end

  class DeleteFirewallRuleGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the firewall rule group that you want to
    # delete.
    member firewall_rule_group_id : ::String, "FirewallRuleGroupId", required: true

    define_shape_methods
  end

  class DeleteFirewallRuleGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A collection of rules used to filter DNS network traffic.
    member firewall_rule_group : AWS::Route53Resolver::FirewallRuleGroup, "FirewallRuleGroup"

    define_shape_methods
  end

  class DeleteFirewallRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the firewall rule group that you want to
    # delete the rule from.
    member firewall_rule_group_id : ::String, "FirewallRuleGroupId", required: true

    # The ID of the domain list that's used in the rule.
    member firewall_domain_list_id : ::String, "FirewallDomainListId"

    # The ID that is created for a DNS Firewall Advanced rule. For an
    # AutoAllowlist rule, use this ID to delete the rule.
    member firewall_threat_protection_id : ::String, "FirewallThreatProtectionId"

    # The DNS query type that the rule you are deleting evaluates. Allowed
    # values are;
    #
    # - A: Returns an IPv4 address.
    # - AAAA: Returns an Ipv6 address.
    # - CAA: Restricts CAs that can create SSL/TLS certifications for the
    #   domain.
    # - CNAME: Returns another domain name.
    # - DS: Record that identifies the DNSSEC signing key of a delegated
    #   zone.
    # - MX: Specifies mail servers.
    # - NAPTR: Regular-expression-based rewriting of domain names.
    # - NS: Authoritative name servers.
    # - PTR: Maps an IP address to a domain name.
    # - SOA: Start of authority record for the zone.
    # - SPF: Lists the servers authorized to send emails from a domain.
    # - SRV: Application specific values that identify servers.
    # - TXT: Verifies email senders and application-specific values.
    # - A query type you define by using the DNS type ID, for example 28 for
    #   AAAA. The values must be defined as TYPENUMBER, where the NUMBER can
    #   be 1-65534, for example, TYPE28. For more information, see [List of
    #   DNS record
    #   types](https://en.wikipedia.org/wiki/List_of_DNS_record_types).
    member qtype : ::String, "Qtype"

    define_shape_methods
  end

  class DeleteFirewallRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The specification for the firewall rule that you just deleted.
    member firewall_rule : AWS::Route53Resolver::FirewallRule, "FirewallRule"

    define_shape_methods
  end

  class DeleteOutpostResolverRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique string that identifies the Resolver on the Outpost.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class DeleteOutpostResolverResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the `DeleteOutpostResolver` 		request, including the
    # status of the request.
    member outpost_resolver : AWS::Route53Resolver::OutpostResolver, "OutpostResolver"

    define_shape_methods
  end

  class DeleteResolverEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Resolver endpoint that you want to delete.
    member resolver_endpoint_id : ::String, "ResolverEndpointId", required: true

    define_shape_methods
  end

  class DeleteResolverEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the `DeleteResolverEndpoint` request, including the
    # status of the request.
    member resolver_endpoint : AWS::Route53Resolver::ResolverEndpoint, "ResolverEndpoint"

    define_shape_methods
  end

  class DeleteResolverQueryLogConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the query logging configuration that you want to delete.
    member resolver_query_log_config_id : ::String, "ResolverQueryLogConfigId", required: true

    define_shape_methods
  end

  class DeleteResolverQueryLogConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the query logging configuration that you deleted,
    # including the status of the request.
    member resolver_query_log_config : AWS::Route53Resolver::ResolverQueryLogConfig, "ResolverQueryLogConfig"

    define_shape_methods
  end

  class DeleteResolverRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Resolver rule that you want to delete.
    member resolver_rule_id : ::String, "ResolverRuleId", required: true

    define_shape_methods
  end

  class DeleteResolverRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the `DeleteResolverRule` request, including the
    # status of the request.
    member resolver_rule : AWS::Route53Resolver::ResolverRule, "ResolverRule"

    define_shape_methods
  end

  class DisassociateFirewallRuleGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the FirewallRuleGroupAssociation.
    member firewall_rule_group_association_id : ::String, "FirewallRuleGroupAssociationId", required: true

    define_shape_methods
  end

  class DisassociateFirewallRuleGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The firewall rule group association that you just removed.
    member firewall_rule_group_association : AWS::Route53Resolver::FirewallRuleGroupAssociation, "FirewallRuleGroupAssociation"

    define_shape_methods
  end

  class DisassociateResolverEndpointIpAddressRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Resolver endpoint that you want to disassociate an IP
    # address from.
    member resolver_endpoint_id : ::String, "ResolverEndpointId", required: true

    # **Required.**
    # The IPv4 address that you want to remove from a Resolver endpoint.
    member ip_address : AWS::Route53Resolver::IpAddressUpdate, "IpAddress", required: true

    define_shape_methods
  end

  class DisassociateResolverEndpointIpAddressResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response to an `DisassociateResolverEndpointIpAddress` request.
    member resolver_endpoint : AWS::Route53Resolver::ResolverEndpoint, "ResolverEndpoint"

    define_shape_methods
  end

  class DisassociateResolverQueryLogConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the query logging configuration that you want to
    # disassociate a specified VPC from.
    member resolver_query_log_config_id : ::String, "ResolverQueryLogConfigId", required: true

    # **Required.**
    # The ID of the Amazon VPC that you want to disassociate from a
    # specified query logging configuration.
    member resource_id : ::String, "ResourceId", required: true

    define_shape_methods
  end

  class DisassociateResolverQueryLogConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A complex type that contains settings for the association that you
    # deleted between an Amazon VPC and a query logging configuration.
    member resolver_query_log_config_association : AWS::Route53Resolver::ResolverQueryLogConfigAssociation, "ResolverQueryLogConfigAssociation"

    define_shape_methods
  end

  class DisassociateResolverRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the VPC that you want to disassociate the Resolver rule
    # from.
    member vpc_id : ::String, "VPCId", required: true

    # **Required.**
    # The ID of the Resolver rule that you want to disassociate from the
    # specified VPC.
    member resolver_rule_id : ::String, "ResolverRuleId", required: true

    define_shape_methods
  end

  class DisassociateResolverRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the `DisassociateResolverRule` request, including
    # the status of the request.
    member resolver_rule_association : AWS::Route53Resolver::ResolverRuleAssociation, "ResolverRuleAssociation"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::DnsThreatProtection, DnsThreatProtection,
    {Dga, "DGA", ""},
    {DnsTunneling, "DNS_TUNNELING", ""},
    {DictionaryDga, "DICTIONARY_DGA", ""},
  )

  # The configuration for a DNS threat protection rule type within the rule
  # type framework.
  class DnsThreatProtectionRuleTypeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of DNS threat protection. Valid values are:
    #
    # - `DGA`: Domain generation algorithms detection. DGAs are used by
    #   attackers to generate a large number of domains to launch malware
    #   attacks.
    # - `DNS_TUNNELING`: DNS tunneling detection. DNS tunneling is used by
    #   attackers to exfiltrate data from the client by using the DNS tunnel
    #   without making a network connection to the client.
    # - `DICTIONARY_DGA`: Dictionary-based domain generation algorithms
    #   detection. Dictionary DGAs use wordlists to generate domains that
    #   appear more legitimate, making them harder to detect than
    #   traditional DGAs.
    member value : ::String, "Value", required: true

    # **Required.**
    # The confidence threshold for DNS Firewall Advanced. You must provide
    # this value when you create or update a DNS Firewall Advanced rule. The
    # confidence level values mean:
    #
    # - `LOW`: Provides the highest detection rate for threats, but also
    #   increases false positives.
    # - `MEDIUM`: Provides a balance between detecting threats and false
    #   positives.
    # - `HIGH`: Detects only the most well corroborated threats with a low
    #   rate of false positives.
    member confidence_threshold : (AWS::Route53Resolver::ConfidenceThreshold | ::String), "ConfidenceThreshold", converter: AWS::Route53Resolver::Converters::ConfidenceThreshold, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::DomainListType, DomainListType,
    {Threat, "THREAT", ""},
    {Content, "CONTENT", ""},
    {Autoallowlist, "AUTOALLOWLIST", ""},
  )

  # For Resolver list operations
  # 			([ListResolverEndpoints](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ListResolverEndpoints.html),
  # 			[ListResolverRules](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ListResolverRules.html),
  # 			[ListResolverRuleAssociations](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ListResolverRuleAssociations.html),
  # 			[ListResolverQueryLogConfigs](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ListResolverQueryLogConfigs.html),
  # 			[ListResolverQueryLogConfigAssociations](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ListResolverQueryLogConfigAssociations.html)),
  # 			and
  # 			[ListResolverDnssecConfigs](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ListResolverDnssecConfigs.html)),
  # 			an optional specification to return a subset of objects.
  #
  # To filter objects, such as Resolver endpoints or Resolver rules, you
  # specify `Name` and `Values`. For example, 			to list only inbound
  # Resolver endpoints, specify `Direction` for `Name` and specify `INBOUND`
  # for `Values`.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the parameter that you want to use to filter objects.
    #
    # The valid values for `Name` depend on the action that you're including
    # the filter in,
    # 			[ListResolverEndpoints](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ListResolverEndpoints.html),
    # 			[ListResolverRules](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ListResolverRules.html),
    # 			[ListResolverRuleAssociations](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ListResolverRuleAssociations.html),
    # 			[ListResolverQueryLogConfigs](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ListResolverQueryLogConfigs.html),
    # 			or
    # 			[ListResolverQueryLogConfigAssociations](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ListResolverQueryLogConfigAssociations.html).
    #
    # **Note:**
    #
    # In early versions of Resolver, values for `Name` were listed as
    # uppercase, with underscore (_) delimiters. For example,
    # 				`CreatorRequestId` was originally listed as `CREATOR_REQUEST_ID`.
    # Uppercase values for `Name` are still supported.
    #
    # **ListResolverEndpoints**
    #
    # Valid values for `Name` include the following:
    #
    # - `CreatorRequestId`: The value that you specified when you created
    #   the Resolver endpoint.
    # - `Direction`: Whether you want to return inbound or outbound Resolver
    #   endpoints. If you specify `DIRECTION` for `Name`, specify `INBOUND`
    #   or `OUTBOUND` for `Values`.
    # - `HostVPCId`: The ID of the VPC that inbound DNS queries pass through
    #   on the way from your network to your VPCs in a region, or the VPC
    #   that outbound queries pass through on the way from your VPCs to your
    #   network. In a
    #   [CreateResolverEndpoint](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_CreateResolverEndpoint.html)
    #   request, `SubnetId` indirectly identifies the VPC. In a
    #   [GetResolverEndpoint](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_GetResolverEndpoint.html)
    #   request, the VPC ID for a Resolver endpoint is returned in the
    #   `HostVPCId` element.
    # - `IpAddressCount`: The number of IP addresses that you have
    #   associated with the Resolver endpoint.
    # - `Name`: The name of the Resolver endpoint.
    # - `SecurityGroupIds`: The IDs of the VPC security groups that you
    #   specified when you created the Resolver endpoint.
    # - `Status`: The status of the Resolver endpoint. If you specify
    #   `Status` for `Name`, specify one of the following status codes for
    #   `Values`: `CREATING`, `OPERATIONAL`, `UPDATING`, `AUTO_RECOVERING`,
    #   `ACTION_NEEDED`, or `DELETING`. For more information, see `Status`
    #   in
    #   [ResolverEndpoint](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ResolverEndpoint.html).
    #
    # **ListResolverRules**
    #
    # Valid values for `Name` include the following:
    #
    # - `CreatorRequestId`: The value that you specified when you created
    #   the Resolver rule.
    # - `DomainName`: The domain name for which Resolver is forwarding DNS
    #   queries to your network. In the value that you specify for `Values`,
    #   include a trailing dot (.) after the domain name. For example, if
    #   the domain name is example.com, specify the following value. Note
    #   the "." after `com`: `example.com.`
    # - `Name`: The name of the Resolver rule.
    # - `ResolverEndpointId`: The ID of the Resolver endpoint that the
    #   Resolver rule is associated with. You can filter on the Resolver
    #   endpoint only for rules that have a value of `FORWARD` for
    #   `RuleType`.
    # - `Status`: The status of the Resolver rule. If you specify `Status`
    #   for `Name`, specify one of the following status codes for `Values`:
    #   `COMPLETE`, `DELETING`, `UPDATING`, or `FAILED`.
    # - `Type`: The type of the Resolver rule. If you specify `TYPE` for
    #   `Name`, specify `FORWARD` or `SYSTEM` for `Values`.
    #
    # **ListResolverRuleAssociations**
    #
    # Valid values for `Name` include the following:
    #
    # - `Name`: The name of the Resolver rule association.
    # - `ResolverRuleId`: The ID of the Resolver rule that is associated
    #   with one or more VPCs.
    # - `Status`: The status of the Resolver rule association. If you
    #   specify `Status` for `Name`, specify one of the following status
    #   codes for `Values`: `CREATING`, `COMPLETE`, `DELETING`, or `FAILED`.
    # - `VPCId`: The ID of the VPC that the Resolver rule is associated
    #   with.
    #
    # **ListResolverQueryLogConfigs**
    #
    # Valid values for `Name` include the following:
    #
    # - `Arn`: The ARN for the query logging configuration.
    # - `AssociationCount`: The number of VPCs that are associated with the
    #   query logging configuration.
    # - `CreationTime`: The date and time that the query logging
    #   configuration was created, in Unix time format and Coordinated
    #   Universal Time (UTC).
    # - `CreatorRequestId`: A unique string that identifies the request that
    #   created the query logging configuration.
    # - `Destination`: The Amazon Web Services service that you want to
    #   forward query logs to. Valid values include the following: `S3`
    # - `CloudWatchLogs`
    # - `KinesisFirehose`
    #
    # `DestinationArn`: The ARN of the location that Resolver is sending
    # query logs to. This value can be the ARN for an 				S3 bucket, a
    # CloudWatch Logs log group, or a Kinesis Data Firehose delivery stream.
    #
    # `Id`: The ID of the query logging configuration
    #
    # `Name`: The name of the query logging configuration
    #
    # `OwnerId`: The Amazon Web Services account ID for the account that
    # created the query logging configuration.
    #
    # `ShareStatus`: An indication of whether the query logging
    # configuration is shared with other Amazon Web Services accounts,
    # 				or was shared with the current account by another Amazon Web
    # Services account. Valid values include: `NOT_SHARED`,
    # `SHARED_WITH_ME`, 				or `SHARED_BY_ME`.
    #
    # `Status`: The status of the query logging configuration. If you
    # specify `Status` for `Name`, 				specify the applicable status code
    # for `Values`: `CREATING`, `CREATED`, 				`DELETING`, or `FAILED`. For
    # more information, see
    # 				[Status](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ResolverQueryLogConfig.html#Route53Resolver-Type-route53resolver_ResolverQueryLogConfig-Status).
    #
    # **ListResolverQueryLogConfigAssociations**
    #
    # Valid values for `Name` include the following:
    #
    # - `CreationTime`: The date and time that the VPC was associated with
    #   the query logging configuration, in Unix time format and Coordinated
    #   Universal Time (UTC).
    # - `Error`: If the value of `Status` is `FAILED`, specify the cause:
    #   `DESTINATION_NOT_FOUND` or `ACCESS_DENIED`.
    # - `Id`: The ID of the query logging association.
    # - `ResolverQueryLogConfigId`: The ID of the query logging
    #   configuration that a VPC is associated with.
    # - `ResourceId`: The ID of the Amazon VPC that is associated with the
    #   query logging configuration.
    # - `Status`: The status of the query logging association. If you
    #   specify `Status` for `Name`, specify the applicable status code for
    #   `Values`: `CREATING`, `CREATED`, `DELETING`, or `FAILED`. For more
    #   information, see
    #   [Status](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ResolverQueryLogConfigAssociation.html#Route53Resolver-Type-route53resolver_ResolverQueryLogConfigAssociation-Status).
    member name : ::String, "Name"

    # When you're using a `List` operation and you want the operation to
    # return a subset of objects, such as Resolver endpoints or Resolver
    # rules, 			the value of the parameter that you want to use to filter
    # objects. For example, to list only inbound Resolver endpoints, specify
    # `Direction` for 			`Name` and specify `INBOUND` for `Values`.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  # The configuration for a content category-based filtering rule. This
  # specifies which content category to use for DNS query evaluation.
  class FirewallAdvancedContentCategoryConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The content category identifier. To retrieve the list of available
    # content categories, call ListFirewallRuleTypes with `RuleType` set to
    # `FirewallAdvancedContentCategory`.
    member category : ::String, "Category", required: true

    define_shape_methods
  end

  # The configuration for a threat category-based filtering rule. This
  # specifies which threat category to use for DNS query evaluation.
  class FirewallAdvancedThreatCategoryConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The threat category identifier. To retrieve the list of available
    # threat categories, call ListFirewallRuleTypes with `RuleType` set to
    # `FirewallAdvancedThreatCategory`.
    member category : ::String, "Category", required: true

    define_shape_methods
  end

  # Configuration of the firewall behavior provided by DNS Firewall for a
  # single VPC from 			Amazon Virtual Private Cloud (Amazon VPC).
  class FirewallConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the firewall configuration.
    member id : ::String, "Id"

    # The ID of the VPC that this firewall configuration applies to.
    member resource_id : ::String, "ResourceId"

    # The Amazon Web Services account ID of the owner of the VPC that this
    # firewall configuration applies to.
    member owner_id : ::String, "OwnerId"

    # Determines how DNS Firewall operates during failures, for example when
    # all traffic that is sent to DNS Firewall fails to receive a reply.
    #
    # - By default, fail open is disabled, which means the failure mode is
    #   closed. This approach favors security over availability. DNS
    #   Firewall returns a failure error when it is unable to properly
    #   evaluate a query.
    # - If you enable this option, the failure mode is open. This approach
    #   favors availability over security. DNS Firewall allows queries to
    #   proceed if it is unable to properly evaluate them.
    #
    # This behavior is only enforced for VPCs that have at least one DNS
    # Firewall rule group association.
    member firewall_fail_open : (AWS::Route53Resolver::FirewallFailOpenStatus | ::String), "FirewallFailOpen", converter: AWS::Route53Resolver::Converters::FirewallFailOpenStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::FirewallDomainImportOperation, FirewallDomainImportOperation,
    {Replace, "REPLACE", ""},
  )

  # High-level information about a list of firewall domains for use in a
  # FirewallRule. This is returned by GetFirewallDomainList.
  #
  # To retrieve the domains that are defined for this domain list, call
  # ListFirewallDomains.
  class FirewallDomainList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the domain list.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the firewall domain list.
    member arn : ::String, "Arn"

    # The name of the domain list.
    member name : ::String, "Name"

    # The number of domain names that are specified in the domain list.
    member domain_count : ::Int32, "DomainCount"

    # The status of the domain list. For the status values of an
    # AutoAllowlist rule's managed domain list, see
    # FirewallDomainListMetadata.
    member status : (AWS::Route53Resolver::FirewallDomainListStatus | ::String), "Status", converter: AWS::Route53Resolver::Converters::FirewallDomainListStatus

    # Additional information about the status of the list, if available.
    member status_message : ::String, "StatusMessage"

    # The owner of the list, used only for lists that are not managed by
    # you. For example, the managed domain list
    # `AWSManagedDomainsMalwareDomainList` has the managed owner name `Route
    # 53 Resolver DNS Firewall`.
    member managed_owner_name : ::String, "ManagedOwnerName"

    # A unique string defined by you to identify the request. This allows
    # you to retry failed 			requests without the risk of running the
    # operation twice. This can be any unique string, 			for example, a
    # timestamp.
    member creator_request_id : ::String, "CreatorRequestId"

    # The date and time that the domain list was created, in Unix time
    # format and Coordinated Universal Time (UTC).
    member creation_time : ::String, "CreationTime"

    # The date and time that the domain list was last modified, in Unix time
    # format and Coordinated Universal Time (UTC).
    member modification_time : ::String, "ModificationTime"

    # The category of the domain list.
    member category : ::String, "Category"

    # The type of the managed domain list, for example `THREAT`.
    member managed_list_type : (AWS::Route53Resolver::DomainListType | ::String), "ManagedListType", converter: AWS::Route53Resolver::Converters::DomainListType

    define_shape_methods
  end

  # Minimal high-level information for a firewall domain list. The action
  # ListFirewallDomainLists returns an array of these objects.
  #
  # To retrieve full information for a firewall domain list, call
  # GetFirewallDomainList and ListFirewallDomains.
  class FirewallDomainListMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the domain list.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the firewall domain list metadata.
    member arn : ::String, "Arn"

    # The name of the domain list.
    member name : ::String, "Name"

    # A unique string defined by you to identify the request. This allows
    # you to retry failed 			requests without the risk of running the
    # operation twice. This can be any unique string, 			for example, a
    # timestamp.
    member creator_request_id : ::String, "CreatorRequestId"

    # The owner of the list, used only for lists that are not managed by
    # you. For example, the managed domain list
    # `AWSManagedDomainsMalwareDomainList` has the managed owner name `Route
    # 53 Resolver DNS Firewall`.
    member managed_owner_name : ::String, "ManagedOwnerName"

    # The type of the managed domain list, for example `THREAT`.
    member managed_list_type : (AWS::Route53Resolver::DomainListType | ::String), "ManagedListType", converter: AWS::Route53Resolver::Converters::DomainListType

    # The category of the domain list.
    member category : ::String, "Category"

    # For an AutoAllowlist domain list, the ID of the firewall rule group
    # that contains the AutoAllowlist rule that owns this domain list.
    # Present only when `ManagedListType` is `AUTOALLOWLIST`.
    member firewall_rule_group_id : ::String, "FirewallRuleGroupId"

    # For an AutoAllowlist domain list, the threat protection ID of the
    # AutoAllowlist rule that owns this domain list. Provide it to
    # ListFirewallRuleDomains to review the observed, allowed, and denied
    # domains. Present only when `ManagedListType` is `AUTOALLOWLIST`.
    member firewall_threat_protection_id : ::String, "FirewallThreatProtectionId"

    # For an AutoAllowlist domain list, the status of the list: `IMPORTING`
    # while domains are being copied from the source domain list specified
    # at rule creation, `COMPLETE_IMPORT_FAILED` if that copy failed,
    # `UPDATING` while a change made with UpdateFirewallDomains is being
    # applied, `COMPLETE` otherwise, and `DELETING` while the owning rule is
    # being deleted. You can't change the list's domains while its status is
    # `IMPORTING`. The first change that you make after a failed copy
    # replaces `COMPLETE_IMPORT_FAILED` with `UPDATING` and then `COMPLETE`.
    # Present only when `ManagedListType` is `AUTOALLOWLIST`. Use
    # GetFirewallDomainList for the status of other domain lists.
    member status : (AWS::Route53Resolver::FirewallDomainListStatus | ::String), "Status", converter: AWS::Route53Resolver::Converters::FirewallDomainListStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::FirewallDomainListStatus, FirewallDomainListStatus,
    {Complete, "COMPLETE", ""},
    {CompleteImportFailed, "COMPLETE_IMPORT_FAILED", ""},
    {Importing, "IMPORTING", ""},
    {Deleting, "DELETING", ""},
    {Updating, "UPDATING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::FirewallDomainRedirectionAction, FirewallDomainRedirectionAction,
    {InspectRedirectionDomain, "INSPECT_REDIRECTION_DOMAIN", ""},
    {TrustRedirectionDomain, "TRUST_REDIRECTION_DOMAIN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::FirewallDomainStatus, FirewallDomainStatus,
    {Observed, "OBSERVED", ""},
    {Allowed, "ALLOWED", ""},
    {Denied, "DENIED", ""},
    {Unknown, "UNKNOWN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::FirewallDomainStatusFilter, FirewallDomainStatusFilter,
    {Observed, "OBSERVED", ""},
    {Allowed, "ALLOWED", ""},
    {Denied, "DENIED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::FirewallDomainUpdateOperation, FirewallDomainUpdateOperation,
    {Add, "ADD", ""},
    {Remove, "REMOVE", ""},
    {Replace, "REPLACE", ""},
    {Deny, "DENY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::FirewallFailOpenStatus, FirewallFailOpenStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
    {UseLocalResourceSetting, "USE_LOCAL_RESOURCE_SETTING", ""},
  )

  # A single firewall rule in a rule group.
  class FirewallRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the Firewall rule group of the rule.
    member firewall_rule_group_id : ::String, "FirewallRuleGroupId"

    # The ID of the domain list that's used in the rule.
    member firewall_domain_list_id : ::String, "FirewallDomainListId"

    # ID of the DNS Firewall Advanced rule.
    member firewall_threat_protection_id : ::String, "FirewallThreatProtectionId"

    # The name of the rule.
    member name : ::String, "Name"

    # The priority of the rule in the rule group. This value must be unique
    # within the rule group. DNS Firewall processes the rules in a rule
    # group by order of priority, starting from the lowest setting.
    member priority : ::Int32, "Priority"

    # The action that DNS Firewall should take on a DNS query when it
    # matches one of the domains in the rule's domain list, or a threat in a
    # DNS Firewall Advanced rule:
    #
    # - `ALLOW` - Permit the request to go through. Not available for DNS
    #   Firewall Advanced rules.
    # - `ALERT` - Permit the request to go through but send an alert to the
    #   logs.
    # - `BLOCK` - Disallow the request. If this is specified, additional
    #   handling details are provided in the rule's `BlockResponse` setting.
    member action : (AWS::Route53Resolver::Action | ::String), "Action", converter: AWS::Route53Resolver::Converters::Action

    # The way that you want DNS Firewall to block the request. Used for the
    # rule action setting `BLOCK`.
    #
    # - `NODATA` - Respond indicating that the query was successful, but no
    #   response is available for it.
    # - `NXDOMAIN` - Respond indicating that the domain name that's in the
    #   query doesn't exist.
    # - `OVERRIDE` - Provide a custom override in the response. This option
    #   requires custom handling details in the rule's `BlockOverride*`
    #   settings.
    member block_response : (AWS::Route53Resolver::BlockResponse | ::String), "BlockResponse", converter: AWS::Route53Resolver::Converters::BlockResponse

    # The custom DNS record to send back in response to the query. Used for
    # the rule action `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    member block_override_domain : ::String, "BlockOverrideDomain"

    # The DNS record's type. This determines the format of the record value
    # that you provided in `BlockOverrideDomain`. Used for the rule action
    # `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    member block_override_dns_type : (AWS::Route53Resolver::BlockOverrideDnsType | ::String), "BlockOverrideDnsType", converter: AWS::Route53Resolver::Converters::BlockOverrideDnsType

    # The recommended amount of time, in seconds, for the DNS resolver or
    # web browser to cache the provided override record. Used for the rule
    # action `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    member block_override_ttl : ::Int32, "BlockOverrideTtl"

    # A unique string defined by you to identify the request. This allows
    # you to retry failed requests without the risk of executing the
    # operation twice. This can be any unique string, for example, a
    # timestamp.
    member creator_request_id : ::String, "CreatorRequestId"

    # The date and time that the rule was created, in Unix time format and
    # Coordinated Universal Time (UTC).
    member creation_time : ::String, "CreationTime"

    # The date and time that the rule was last modified, in Unix time format
    # and Coordinated Universal Time (UTC).
    member modification_time : ::String, "ModificationTime"

    # How you want the the rule to evaluate DNS redirection in the DNS
    # redirection chain, such as CNAME or DNAME.
    #
    # `INSPECT_REDIRECTION_DOMAIN`: (Default) inspects all domains in the
    # redirection chain. The individual domains in the redirection chain
    # must be 			added to the domain list.
    #
    # `TRUST_REDIRECTION_DOMAIN`: Inspects only the first domain in the
    # redirection chain. You don't need to add the subsequent domains in the
    # domain in the redirection list to 			the domain list.
    member firewall_domain_redirection_action : (AWS::Route53Resolver::FirewallDomainRedirectionAction | ::String), "FirewallDomainRedirectionAction", converter: AWS::Route53Resolver::Converters::FirewallDomainRedirectionAction

    # The DNS query type you want the rule to evaluate. Allowed values are;
    #
    # - A: Returns an IPv4 address.
    # - AAAA: Returns an Ipv6 address.
    # - CAA: Restricts CAs that can create SSL/TLS certifications for the
    #   domain.
    # - CNAME: Returns another domain name.
    # - DS: Record that identifies the DNSSEC signing key of a delegated
    #   zone.
    # - MX: Specifies mail servers.
    # - NAPTR: Regular-expression-based rewriting of domain names.
    # - NS: Authoritative name servers.
    # - PTR: Maps an IP address to a domain name.
    # - SOA: Start of authority record for the zone.
    # - SPF: Lists the servers authorized to send emails from a domain.
    # - SRV: Application specific values that identify servers.
    # - TXT: Verifies email senders and application-specific values.
    # - A query type you define by using the DNS type ID, for example 28 for
    #   AAAA. The values must be defined as TYPENUMBER, where the NUMBER can
    #   be 1-65534, for example, TYPE28. For more information, see [List of
    #   DNS record
    #   types](https://en.wikipedia.org/wiki/List_of_DNS_record_types).
    member qtype : ::String, "Qtype"

    # The type of the DNS Firewall Advanced rule. Valid values are:
    #
    # - `DGA`: Domain generation algorithms detection. DGAs are used by
    #   attackers to generate a large number of domains to launch malware
    #   attacks.
    # - `DNS_TUNNELING`: DNS tunneling detection. DNS tunneling is used by
    #   attackers to exfiltrate data from the client by using the DNS tunnel
    #   without making a network connection to the client.
    # - `DICTIONARY_DGA`: Dictionary-based domain generation algorithms
    #   detection. Dictionary DGAs use wordlists to generate domains that
    #   appear more legitimate, making them harder to detect than
    #   traditional DGAs.
    member dns_threat_protection : (AWS::Route53Resolver::DnsThreatProtection | ::String), "DnsThreatProtection", converter: AWS::Route53Resolver::Converters::DnsThreatProtection

    # The confidence threshold for DNS Firewall Advanced. You must provide
    # this value when you create a DNS Firewall Advanced rule. The
    # confidence 			level values mean:
    #
    # - `LOW`: Provides the highest detection rate for threats, but also
    #   increases false positives.
    # - `MEDIUM`: Provides a balance between detecting threats and false
    #   positives.
    # - `HIGH`: Detects only the most well corroborated threats with a low
    #   rate of false positives.
    member confidence_threshold : (AWS::Route53Resolver::ConfidenceThreshold | ::String), "ConfidenceThreshold", converter: AWS::Route53Resolver::Converters::ConfidenceThreshold

    # The rule type configuration for the firewall rule. This is a tagged
    # union — exactly one of its members will be populated. Possible
    # members are:
    #
    # - `FirewallAdvancedContentCategory` — an Amazon Web Services-managed
    #   content category (for example, `VIOLENCE_AND_HATE_SPEECH`).
    # - `FirewallAdvancedThreatCategory` — an Amazon Web Services-managed
    #   advanced threat category (for example, `PHISHING`).
    # - `DnsThreatProtection` — a built-in DNS Firewall Advanced threat
    #   detector (`DGA`, `DNS_TUNNELING`, or `DICTIONARY_DGA`).
    # - `PartnerThreatProtection` — a third-party threat feed delivered
    #   through Amazon Web Services Marketplace.
    # - `AutoAllowlist` — an AutoAllowlist rule, which allows the domains
    #   on its managed domain list. See AutoAllowlistConfig.
    #
    # To enumerate the values supported in your account, call
    # ListFirewallRuleTypes.
    member firewall_rule_type : AWS::Route53Resolver::FirewallRuleType, "FirewallRuleType"

    # The lifecycle state of the firewall rule. Possible values:
    #
    # - `CREATING` — DNS Firewall is provisioning the rule. Rules created
    #   with the `PartnerThreatProtection` rule type begin in this state
    #   while DNS Firewall verifies the calling account's Amazon Web
    #   Services Marketplace entitlement. Rules created with the
    #   `AutoAllowlist` rule type begin in this state while DNS Firewall
    #   reads the look-back window of each VPC that uses the rule group.
    # - `COMPLETE` — The rule is provisioned and enforcing matches.
    # - `CREATION_FAILED` — Provisioning failed. `StatusMessage` contains
    #   a human-readable reason. A rule in this state is immutable:
    #   UpdateFirewallRule rejects the request, and the rule must be removed
    #   with DeleteFirewallRule.
    #
    # For rules that do not require asynchronous provisioning, this field
    # may be absent.
    member status : ::String, "Status"

    # An additional message about the rule's lifecycle state. Populated when
    # `Status` is `CREATION_FAILED` to describe why provisioning failed.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  # A domain that DNS Firewall observed for an AutoAllowlist rule, with its
  # review status and request volume. Counts are aggregated across all VPCs
  # that use the rule group, through a rule group association or through a
  # Route 53 Profile that includes the rule group, including VPCs in other
  # accounts. The domain isn't attributed to the VPC or account in which it
  # was observed.
  class FirewallRuleDomain
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The domain name.
    member domain_name : ::String, "DomainName"

    # The review status of the domain:
    #
    # - `OBSERVED` - DNS Firewall saw the domain in the VPCs' DNS traffic
    #   and listed it for your review. The look-back window seeds the
    #   initial observed domains. After that, a domain becomes observed when
    #   any DNS Firewall rule blocks a query for it from a VPC that uses the
    #   rule group, including rules in other rule groups, or when you remove
    #   it from the managed domain list with `REMOVE`. An observed domain
    #   can already be on the managed domain list, for example when a rule
    #   that is evaluated before the AutoAllowlist rule blocks it. An `ADD`
    #   request fails as a whole if any of its domains is already on the
    #   list, so check the list first by calling ListFirewallRuleDomains
    #   with `FirewallDomainListId`. The managed domain list returns each
    #   domain name with a trailing period (for example, `example.com.`),
    #   and the observed, allowed, and denied domains are returned without
    #   one (`example.com`), so remove the trailing period before you
    #   compare them. DNS Firewall keeps up to 10,000 domains in each status
    #   for a rule. While a status is full, a newly blocked domain might not
    #   be listed. Allowing or denying observed domains makes room, and so
    #   do observed domains that stop being queried. To find blocked domains
    #   that aren't listed, check your Resolver query logs. For more
    #   information, see [Considerations for Automated
    #   Allowlists](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/firewall-advanced-automated-allowlists.html#firewall-advanced-automated-allowlists-considerations)
    #   in the *Amazon Route 53 Developer Guide*. To keep observing new
    #   domains, place a rule that blocks the domains you haven't approved
    #   after the AutoAllowlist rule. Domains from the look-back period that
    #   keep being queried and aren't blocked move to `ALLOWED` about a day
    #   after DNS Firewall reads them from the look-back window. Observed
    #   domains can include domains that a threat protection rule blocked,
    #   and the response doesn't say which rule blocked a domain, so review
    #   them before you allow them. Place rules that block known threats
    #   before the AutoAllowlist rule in each VPC's rule evaluation order,
    #   so that an allowed domain can't bypass them.
    # - `ALLOWED` - DNS Firewall allowed queries for the domain, whether or
    #   not the domain is in the rule's managed domain list. A domain that
    #   you approve with the `ADD` operation of UpdateFirewallDomains is
    #   also listed as allowed. To get the domains in the managed domain
    #   list (the allowlist that the rule enforces), call
    #   ListFirewallRuleDomains with `FirewallDomainListId`. Names in the
    #   managed domain list end with a trailing period, and names returned
    #   for a status don't.
    # - `DENIED` - The domain was denied with the `DENY` operation of
    #   UpdateFirewallDomains, which also removes it from the managed domain
    #   list if it was there. A denied domain that is still queried and not
    #   blocked can move to `ALLOWED`.
    member domain_status : (AWS::Route53Resolver::FirewallDomainStatus | ::String), "DomainStatus", converter: AWS::Route53Resolver::Converters::FirewallDomainStatus

    # The number of DNS requests observed for this domain in the last 24
    # hours.
    member last24_hour_requests : ::Int64, "Last24HourRequests"

    # The total number of DNS requests observed for this domain since it was
    # first added, including the requests in the look-back window that
    # seeded the rule.
    member total_requests : ::Int64, "TotalRequests"

    # The date and time when the domain was first observed and added, in RFC
    # 3339 format.
    member added_time : ::String, "AddedTime"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::FirewallRuleDomainSortBy, FirewallRuleDomainSortBy,
    {TimeAdded, "TIME_ADDED", ""},
    {DailyTotal, "DAILY_TOTAL", ""},
    {TotalRequests, "TOTAL_REQUESTS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::FirewallRuleDomainSortOrder, FirewallRuleDomainSortOrder,
    {Asc, "ASC", ""},
    {Desc, "DESC", ""},
  )

  # High-level information for a firewall rule group. A firewall rule group
  # is a collection of rules that DNS Firewall uses to filter DNS network
  # traffic for a VPC. To retrieve the rules for the rule group, call
  # ListFirewallRules.
  class FirewallRuleGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the rule group.
    member id : ::String, "Id"

    # The ARN (Amazon Resource Name) of the rule group.
    member arn : ::String, "Arn"

    # The name of the rule group.
    member name : ::String, "Name"

    # The number of rules in the rule group.
    member rule_count : ::Int32, "RuleCount"

    # The status of the domain list.
    member status : (AWS::Route53Resolver::FirewallRuleGroupStatus | ::String), "Status", converter: AWS::Route53Resolver::Converters::FirewallRuleGroupStatus

    # Additional information about the status of the rule group, if
    # available.
    member status_message : ::String, "StatusMessage"

    # The Amazon Web Services account ID for the account that created the
    # rule group. When a rule group is shared with your account, this is the
    # account that has shared the rule group with you.
    member owner_id : ::String, "OwnerId"

    # A unique string defined by you to identify the request. This allows
    # you to retry failed 			requests without the risk of running the
    # operation twice. This can be any unique string, 			for example, a
    # timestamp.
    member creator_request_id : ::String, "CreatorRequestId"

    # Whether the rule group is shared with other Amazon Web Services
    # accounts, or was shared with the current account by another Amazon Web
    # Services account. Sharing is configured through Resource Access
    # Manager (RAM).
    member share_status : (AWS::Route53Resolver::ShareStatus | ::String), "ShareStatus", converter: AWS::Route53Resolver::Converters::ShareStatus

    # The date and time that the rule group was created, in Unix time format
    # and Coordinated Universal Time (UTC).
    member creation_time : ::String, "CreationTime"

    # The date and time that the rule group was last modified, in Unix time
    # format and Coordinated Universal Time (UTC).
    member modification_time : ::String, "ModificationTime"

    define_shape_methods
  end

  # An association between a firewall rule group and a VPC, which enables
  # DNS filtering for 			the VPC.
  class FirewallRuleGroupAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the association.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the firewall rule group association.
    member arn : ::String, "Arn"

    # The unique identifier of the firewall rule group.
    member firewall_rule_group_id : ::String, "FirewallRuleGroupId"

    # The unique identifier of the VPC that is associated with the rule
    # group.
    member vpc_id : ::String, "VpcId"

    # The name of the association.
    member name : ::String, "Name"

    # The setting that determines the processing order of the rule group
    # among the rule groups that are associated with a single VPC. DNS
    # Firewall filters VPC traffic starting from rule group with the lowest
    # numeric priority setting.
    member priority : ::Int32, "Priority"

    # If enabled, this setting disallows modification or removal of the
    # association, to help prevent against accidentally altering DNS
    # firewall protections.
    member mutation_protection : (AWS::Route53Resolver::MutationProtectionStatus | ::String), "MutationProtection", converter: AWS::Route53Resolver::Converters::MutationProtectionStatus

    # The owner of the association, used only for associations that are not
    # managed by you. If you use Firewall Manager to manage your DNS
    # Firewalls, then this reports Firewall Manager as the managed owner.
    member managed_owner_name : ::String, "ManagedOwnerName"

    # The current status of the association.
    member status : (AWS::Route53Resolver::FirewallRuleGroupAssociationStatus | ::String), "Status", converter: AWS::Route53Resolver::Converters::FirewallRuleGroupAssociationStatus

    # Additional information about the status of the response, if available.
    member status_message : ::String, "StatusMessage"

    # A unique string defined by you to identify the request. This allows
    # you to retry failed 			requests without the risk of running the
    # operation twice. This can be any unique string, 			for example, a
    # timestamp.
    member creator_request_id : ::String, "CreatorRequestId"

    # The date and time that the association was created, in Unix time
    # format and Coordinated Universal Time (UTC).
    member creation_time : ::String, "CreationTime"

    # The date and time that the association was last modified, in Unix time
    # format and Coordinated Universal Time (UTC).
    member modification_time : ::String, "ModificationTime"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::FirewallRuleGroupAssociationStatus, FirewallRuleGroupAssociationStatus,
    {Complete, "COMPLETE", ""},
    {Deleting, "DELETING", ""},
    {Updating, "UPDATING", ""},
  )

  # Minimal high-level information for a firewall rule group. The action
  # ListFirewallRuleGroups returns an array of these objects.
  #
  # To retrieve full information for a firewall rule group, call
  # GetFirewallRuleGroup and ListFirewallRules.
  class FirewallRuleGroupMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the rule group.
    member id : ::String, "Id"

    # The ARN (Amazon Resource Name) of the rule group.
    member arn : ::String, "Arn"

    # The name of the rule group.
    member name : ::String, "Name"

    # The Amazon Web Services account ID for the account that created the
    # rule group. When a rule group is shared with your account, this is the
    # account that has shared the rule group with you.
    member owner_id : ::String, "OwnerId"

    # A unique string defined by you to identify the request. This allows
    # you to retry failed 			requests without the risk of running the
    # operation twice. This can be any unique string, 			for example, a
    # timestamp.
    member creator_request_id : ::String, "CreatorRequestId"

    # Whether the rule group is shared with other Amazon Web Services
    # accounts, or was shared with the current account by another Amazon Web
    # Services account. Sharing is configured through Resource Access
    # Manager (RAM).
    member share_status : (AWS::Route53Resolver::ShareStatus | ::String), "ShareStatus", converter: AWS::Route53Resolver::Converters::ShareStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::FirewallRuleGroupStatus, FirewallRuleGroupStatus,
    {Complete, "COMPLETE", ""},
    {Deleting, "DELETING", ""},
    {Updating, "UPDATING", ""},
  )

  # The rule-type configuration for a DNS Firewall rule. `FirewallRuleType`
  # is a tagged union — exactly one member must be set per rule, and the
  # member determines what the rule matches against. This shape is mutually
  # exclusive with the top-level `FirewallDomainListId` and
  # `DnsThreatProtection` fields on CreateFirewallRule and
  # UpdateFirewallRule.
  #
  # Call ListFirewallRuleTypes to discover which rule-type variants and
  # which values within each variant are available in your account and
  # Region.
  class FirewallRuleType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Configures the rule to match a third-party threat feed delivered
    # through Amazon Web Services Marketplace. The calling account must hold
    # an active subscription to the partner product named in `Partner`; if
    # the subscription is missing or revoked, the rule is created with
    # `Status` `CREATION_FAILED` and cannot be modified — only deleted.
    # See PartnerThreatProtectionConfig.
    member partner_threat_protection : AWS::Route53Resolver::PartnerThreatProtectionConfig, "PartnerThreatProtection"

    # Configures the rule to match an Amazon Web Services-managed content
    # category (for example, `VIOLENCE_AND_HATE_SPEECH`). See
    # FirewallAdvancedContentCategoryConfig.
    member firewall_advanced_content_category : AWS::Route53Resolver::FirewallAdvancedContentCategoryConfig, "FirewallAdvancedContentCategory"

    # Configures the rule to match an Amazon Web Services-managed advanced
    # threat category (for example, `PHISHING`). See
    # FirewallAdvancedThreatCategoryConfig.
    member firewall_advanced_threat_category : AWS::Route53Resolver::FirewallAdvancedThreatCategoryConfig, "FirewallAdvancedThreatCategory"

    # Configures the rule to match a built-in DNS Firewall Advanced threat
    # detector — `DGA`, `DNS_TUNNELING`, or `DICTIONARY_DGA`. See
    # DnsThreatProtectionRuleTypeConfig.
    member dns_threat_protection : AWS::Route53Resolver::DnsThreatProtectionRuleTypeConfig, "DnsThreatProtection"

    # Configures the rule as an AutoAllowlist rule, which observes the DNS
    # traffic of the VPCs that use the rule group, through a rule group
    # association or a Route 53 Profile, so that you can review the domains
    # and allow them. See AutoAllowlistConfig.
    member auto_allowlist : AWS::Route53Resolver::AutoAllowlistConfig, "AutoAllowlist"

    define_shape_methods
  end

  # The definition of an available rule type that can be used in DNS
  # Firewall rules. This is returned by ListFirewallRuleTypes.
  class FirewallRuleTypeDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The category or class of the rule type, such as
    # `FirewallAdvancedContentCategory` or `FirewallAdvancedThreatCategory`.
    member rule_type : ::String, "RuleType"

    # The specific identifier within the rule type category, such as
    # `VIOLENCE_AND_HATE_SPEECH` or `PHISHING`.
    member value : ::String, "Value"

    # The display name of the rule type.
    member display_name : ::String, "DisplayName"

    # A description of the rule type.
    member description : ::String, "Description"

    # For rule types that require an external subscription (today, only the
    # `PartnerThreatProtection` variant), describes the Amazon Web Services
    # Marketplace product that backs the rule type. Absent for rule types
    # that are managed by Amazon Web Services and do not require a separate
    # subscription. See SubscriptionInfo.
    member subscription_info : AWS::Route53Resolver::SubscriptionInfo, "SubscriptionInfo"

    define_shape_methods
  end

  class GetFirewallConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the VPC from Amazon VPC that the configuration is for.
    member resource_id : ::String, "ResourceId", required: true

    define_shape_methods
  end

  class GetFirewallConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Configuration of the firewall behavior provided by DNS Firewall for a
    # single VPC from 			AmazonVPC.
    member firewall_config : AWS::Route53Resolver::FirewallConfig, "FirewallConfig"

    define_shape_methods
  end

  class GetFirewallDomainListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the domain list.
    member firewall_domain_list_id : ::String, "FirewallDomainListId", required: true

    define_shape_methods
  end

  class GetFirewallDomainListResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The domain list that you requested.
    member firewall_domain_list : AWS::Route53Resolver::FirewallDomainList, "FirewallDomainList"

    # For an AutoAllowlist domain list, the ID of the firewall rule group
    # that contains the AutoAllowlist rule that owns this domain list.
    # Present only when `ManagedListType` is `AUTOALLOWLIST`.
    member firewall_rule_group_id : ::String, "FirewallRuleGroupId"

    # For an AutoAllowlist domain list, the threat protection ID of the
    # AutoAllowlist rule that owns this domain list. Provide it to
    # ListFirewallRuleDomains to review the observed, allowed, and denied
    # domains. Present only when `ManagedListType` is `AUTOALLOWLIST`.
    member firewall_threat_protection_id : ::String, "FirewallThreatProtectionId"

    define_shape_methods
  end

  class GetFirewallRuleGroupAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the FirewallRuleGroupAssociation.
    member firewall_rule_group_association_id : ::String, "FirewallRuleGroupAssociationId", required: true

    define_shape_methods
  end

  class GetFirewallRuleGroupAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The association that you requested.
    member firewall_rule_group_association : AWS::Route53Resolver::FirewallRuleGroupAssociation, "FirewallRuleGroupAssociation"

    define_shape_methods
  end

  class GetFirewallRuleGroupPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN (Amazon Resource Name) for the rule group.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  class GetFirewallRuleGroupPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Identity and Access Management (Amazon Web Services IAM) policy
    # for sharing the specified rule 			group. You can use the policy to
    # share the rule group using Resource Access Manager 			(RAM).
    member firewall_rule_group_policy : ::String, "FirewallRuleGroupPolicy"

    define_shape_methods
  end

  class GetFirewallRuleGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the firewall rule group.
    member firewall_rule_group_id : ::String, "FirewallRuleGroupId", required: true

    define_shape_methods
  end

  class GetFirewallRuleGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A collection of rules used to filter DNS network traffic.
    member firewall_rule_group : AWS::Route53Resolver::FirewallRuleGroup, "FirewallRuleGroup"

    define_shape_methods
  end

  class GetOutpostResolverRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Resolver on the Outpost.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class GetOutpostResolverResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the `GetOutpostResolver` 		request, including the
    # status of the request.
    member outpost_resolver : AWS::Route53Resolver::OutpostResolver, "OutpostResolver"

    define_shape_methods
  end

  class GetResolverConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Resource ID of the Amazon VPC that you want to get information about.
    member resource_id : ::String, "ResourceId", required: true

    define_shape_methods
  end

  class GetResolverConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the behavior configuration of Route 53 Resolver
    # behavior for the VPC you 			specified in the `GetResolverConfig`
    # request.
    member resolver_config : AWS::Route53Resolver::ResolverConfig, "ResolverConfig"

    define_shape_methods
  end

  class GetResolverDnssecConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the virtual private cloud (VPC) for the DNSSEC validation
    # status.
    member resource_id : ::String, "ResourceId", required: true

    define_shape_methods
  end

  class GetResolverDnssecConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The information about a configuration for DNSSEC validation.
    member resolver_dnssec_config : AWS::Route53Resolver::ResolverDnssecConfig, "ResolverDNSSECConfig"

    define_shape_methods
  end

  class GetResolverEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Resolver endpoint that you want to get information
    # about.
    member resolver_endpoint_id : ::String, "ResolverEndpointId", required: true

    define_shape_methods
  end

  class GetResolverEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the Resolver endpoint that you specified in a
    # `GetResolverEndpoint` request.
    member resolver_endpoint : AWS::Route53Resolver::ResolverEndpoint, "ResolverEndpoint"

    define_shape_methods
  end

  class GetResolverQueryLogConfigAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Resolver query logging configuration association that
    # you want to get information about.
    member resolver_query_log_config_association_id : ::String, "ResolverQueryLogConfigAssociationId", required: true

    define_shape_methods
  end

  class GetResolverQueryLogConfigAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the Resolver query logging configuration association
    # that you specified in a `GetQueryLogConfigAssociation` request.
    member resolver_query_log_config_association : AWS::Route53Resolver::ResolverQueryLogConfigAssociation, "ResolverQueryLogConfigAssociation"

    define_shape_methods
  end

  class GetResolverQueryLogConfigPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the query logging configuration that you want to get the
    # query logging policy for.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  class GetResolverQueryLogConfigPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the query logging policy for the query logging
    # configuration that you specified in a
    # 			`GetResolverQueryLogConfigPolicy` request.
    member resolver_query_log_config_policy : ::String, "ResolverQueryLogConfigPolicy"

    define_shape_methods
  end

  class GetResolverQueryLogConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Resolver query logging configuration that you want to
    # get information about.
    member resolver_query_log_config_id : ::String, "ResolverQueryLogConfigId", required: true

    define_shape_methods
  end

  class GetResolverQueryLogConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the Resolver query logging configuration that you
    # specified in a `GetQueryLogConfig` request.
    member resolver_query_log_config : AWS::Route53Resolver::ResolverQueryLogConfig, "ResolverQueryLogConfig"

    define_shape_methods
  end

  class GetResolverRuleAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Resolver rule association that you want to get
    # information about.
    member resolver_rule_association_id : ::String, "ResolverRuleAssociationId", required: true

    define_shape_methods
  end

  class GetResolverRuleAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the Resolver rule association that you specified in
    # a `GetResolverRuleAssociation` request.
    member resolver_rule_association : AWS::Route53Resolver::ResolverRuleAssociation, "ResolverRuleAssociation"

    define_shape_methods
  end

  class GetResolverRulePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Resolver rule that you want to get the Resolver rule
    # policy for.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  class GetResolverRulePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Resolver rule policy for the rule that you specified in a
    # `GetResolverRulePolicy` request.
    member resolver_rule_policy : ::String, "ResolverRulePolicy"

    define_shape_methods
  end

  class GetResolverRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Resolver rule that you want to get information about.
    member resolver_rule_id : ::String, "ResolverRuleId", required: true

    define_shape_methods
  end

  class GetResolverRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the Resolver rule that you specified in a
    # `GetResolverRule` request.
    member resolver_rule : AWS::Route53Resolver::ResolverRule, "ResolverRule"

    define_shape_methods
  end

  class ImportFirewallDomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the domain list that you want to modify with the import
    # operation.
    member firewall_domain_list_id : ::String, "FirewallDomainListId", required: true

    # **Required.**
    # What you want DNS Firewall to do with the domains that are listed in
    # the file. This must be set to `REPLACE`, which updates the domain list
    # to exactly match the list in the file.
    member operation : (AWS::Route53Resolver::FirewallDomainImportOperation | ::String), "Operation", converter: AWS::Route53Resolver::Converters::FirewallDomainImportOperation, required: true

    # **Required.**
    # The fully qualified URL or URI of the file stored in Amazon Simple
    # Storage Service 			(Amazon S3) that contains the list of domains to
    # import.
    #
    # The file must be in an S3 bucket that's in the same Region as your DNS
    # Firewall. The file must be a text file and must contain a single
    # domain per line.
    member domain_file_url : ::String, "DomainFileUrl", required: true

    define_shape_methods
  end

  class ImportFirewallDomainsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Id of the firewall domain list that DNS Firewall just updated.
    member id : ::String, "Id"

    # The name of the domain list.
    member name : ::String, "Name"

    # Status of the import request.
    member status : (AWS::Route53Resolver::FirewallDomainListStatus | ::String), "Status", converter: AWS::Route53Resolver::Converters::FirewallDomainListStatus

    # Additional information about the status of the list, if available.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  struct InternalServiceErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We encountered an unknown error. Try again in a few minutes.
  class InternalServiceErrorException < ServiceError
    json_error InternalServiceErrorExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidNextTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The value that you specified for `NextToken` in a `List` request isn't
  # valid.
  class InvalidNextTokenException < ServiceError
    json_error InvalidNextTokenExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # For an `InvalidParameterException` error, the name of the parameter
    # that's invalid.
    member field_name : ::String, "FieldName"

    define_shape_methods
  end

  # One or more parameters in this request are not valid.
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidPolicyDocumentPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified Resolver rule policy is invalid.
  class InvalidPolicyDocument < ServiceError
    json_error InvalidPolicyDocumentPayload, message: message, message_key: "Message"
  end

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request is invalid.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidTagExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified tag is invalid.
  class InvalidTagException < ServiceError
    json_error InvalidTagExceptionPayload, message: message, message_key: "Message"
  end

  # In a
  # 			[CreateResolverEndpoint](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_CreateResolverEndpoint.html)
  # 			request, the IP address that DNS queries originate from (for outbound
  # endpoints) or that you forward DNS queries to (for inbound endpoints).
  # 			`IpAddressRequest` also includes the ID of the subnet that contains
  # the IP address.
  class IpAddressRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the subnet that contains the IP address.
    #
    # We recommend using [VPC Resolver on
    # Outposts](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/outpost-resolver-getting-started.html)
    # to create endpoints on Outposts Racks.
    #
    # **Important:**
    #
    # Outposts subnets with [Local Network Interface
    # (LNI)](https://docs.aws.amazon.com/outposts/latest/server-userguide/local-network-interface.html)
    # enabled are not compatible with Route 53 Resolver endpoints. If you
    # enable LNI on a subnet that contains Route 53 Resolver endpoint
    # elastic network interfaces (ENIs), those ENIs will stop functioning.
    # For more information, see [Subnet compatibility for Resolver
    # endpoints](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/best-practices-resolver.html#best-practices-resolver-subnet-compatibility)
    # in the *Amazon Route 53 Developer Guide*.
    member subnet_id : ::String, "SubnetId", required: true

    # The IPv4 address that you want to use for DNS queries.
    member ip : ::String, "Ip"

    # The IPv6 address that you want to use for DNS queries.
    member ipv6 : ::String, "Ipv6"

    define_shape_methods
  end

  # In the response to a
  # 			[GetResolverEndpoint](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_GetResolverEndpoint.html)
  # 			request, information about the IP addresses that the Resolver
  # endpoint uses for DNS queries.
  class IpAddressResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of one IP address.
    member ip_id : ::String, "IpId"

    # The ID of one subnet.
    member subnet_id : ::String, "SubnetId"

    # One IPv4 address that the Resolver endpoint uses for DNS queries.
    member ip : ::String, "Ip"

    # One IPv6 address that the Resolver endpoint uses for DNS queries.
    member ipv6 : ::String, "Ipv6"

    # A status code that gives the current status of the request.
    member status : (AWS::Route53Resolver::IpAddressStatus | ::String), "Status", converter: AWS::Route53Resolver::Converters::IpAddressStatus

    # A message that provides additional information about the status of the
    # request.
    member status_message : ::String, "StatusMessage"

    # The date and time that the IP address was created, in Unix time format
    # and Coordinated Universal Time (UTC).
    member creation_time : ::String, "CreationTime"

    # The date and time that the IP address was last modified, in Unix time
    # format and Coordinated Universal Time (UTC).
    member modification_time : ::String, "ModificationTime"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::IpAddressStatus, IpAddressStatus,
    {Creating, "CREATING", ""},
    {FailedCreation, "FAILED_CREATION", ""},
    {FailedCreationInsufficientEc2CapacityInOutpost, "FAILED_CREATION_INSUFFICIENT_EC2_CAPACITY_IN_OUTPOST", ""},
    {Attaching, "ATTACHING", ""},
    {Attached, "ATTACHED", ""},
    {RemapDetaching, "REMAP_DETACHING", ""},
    {RemapAttaching, "REMAP_ATTACHING", ""},
    {Detaching, "DETACHING", ""},
    {FailedResourceGone, "FAILED_RESOURCE_GONE", ""},
    {Deleting, "DELETING", ""},
    {DeleteFailedFasExpired, "DELETE_FAILED_FAS_EXPIRED", ""},
    {Updating, "UPDATING", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {Isolated, "ISOLATED", ""},
  )

  # In an
  # 			[UpdateResolverEndpoint](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_UpdateResolverEndpoint.html)
  # 			request, information about an IP address to update.
  class IpAddressUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # *Only when removing an IP address from a Resolver endpoint*: The ID of
    # the IP address that you want to remove. 			To get this ID, use
    # 			[GetResolverEndpoint](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_GetResolverEndpoint.html).
    member ip_id : ::String, "IpId"

    # The ID of the subnet that includes the IP address that you want to
    # update. To get this ID, use
    # 			[GetResolverEndpoint](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_GetResolverEndpoint.html).
    #
    # We recommend using [VPC Resolver on
    # Outposts](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/outpost-resolver-getting-started.html)
    # to create endpoints on Outposts Racks.
    #
    # **Important:**
    #
    # Outposts subnets with [Local Network Interface
    # (LNI)](https://docs.aws.amazon.com/outposts/latest/server-userguide/local-network-interface.html)
    # enabled are not compatible with Route 53 Resolver endpoints. If you
    # enable LNI on a subnet that contains Route 53 Resolver endpoint
    # elastic network interfaces (ENIs), those ENIs will stop functioning.
    # For more information, see [Subnet compatibility for Resolver
    # endpoints](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/best-practices-resolver.html#best-practices-resolver-subnet-compatibility)
    # in the *Amazon Route 53 Developer Guide*.
    member subnet_id : ::String, "SubnetId"

    # The new IPv4 address.
    member ip : ::String, "Ip"

    # The new IPv6 address.
    member ipv6 : ::String, "Ipv6"

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # For a `LimitExceededException` error, the type of resource that
    # exceeded the current limit.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The request caused one or more limits to be exceeded.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class ListFirewallConfigsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of objects that you want Resolver to return for
    # this request. If more objects are available, in the response, Resolver
    # provides a `NextToken` value that you can use in a subsequent call to
    # get the next batch of objects.
    #
    # If you don't specify a value for `MaxResults`, Resolver returns up to
    # 100 objects.
    member max_results : ::Int32, "MaxResults"

    # For the first call to this list request, omit this value.
    #
    # When you request a list of objects, Resolver returns at most the
    # number of objects specified in `MaxResults`. If more objects are
    # available for retrieval, Resolver returns a `NextToken` value in the
    # response. To retrieve the next batch of objects, use the token that
    # was returned for the prior request in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFirewallConfigsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If objects are still available for retrieval, Resolver returns this
    # token in the response. To retrieve the next batch of objects, provide
    # this token in your next request.
    member next_token : ::String, "NextToken"

    # The configurations for the firewall behavior provided by DNS Firewall
    # for VPCs from 			Amazon Virtual Private Cloud (Amazon VPC).
    member firewall_configs : ::Array(AWS::Route53Resolver::FirewallConfig), "FirewallConfigs"

    define_shape_methods
  end

  class ListFirewallDomainListsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of objects that you want Resolver to return for
    # this request. If more objects are available, in the response, Resolver
    # provides a `NextToken` value that you can use in a subsequent call to
    # get the next batch of objects.
    #
    # If you don't specify a value for `MaxResults`, Resolver returns up to
    # 100 objects.
    member max_results : ::Int32, "MaxResults"

    # For the first call to this list request, omit this value.
    #
    # When you request a list of objects, Resolver returns at most the
    # number of objects specified in `MaxResults`. If more objects are
    # available for retrieval, Resolver returns a `NextToken` value in the
    # response. To retrieve the next batch of objects, use the token that
    # was returned for the prior request in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFirewallDomainListsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If objects are still available for retrieval, Resolver returns this
    # token in the response. To retrieve the next batch of objects, provide
    # this token in your next request.
    member next_token : ::String, "NextToken"

    # A list of the domain lists that you have defined.
    #
    # This might be a partial list of the domain lists that you've defined.
    # For information, 			see `MaxResults`.
    member firewall_domain_lists : ::Array(AWS::Route53Resolver::FirewallDomainListMetadata), "FirewallDomainLists"

    define_shape_methods
  end

  class ListFirewallDomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the domain list whose domains you want to retrieve.
    member firewall_domain_list_id : ::String, "FirewallDomainListId", required: true

    # The maximum number of objects that you want Resolver to return for
    # this request. If more objects are available, in the response, Resolver
    # provides a `NextToken` value that you can use in a subsequent call to
    # get the next batch of objects.
    #
    # If you don't specify a value for `MaxResults`, Resolver returns up to
    # 100 objects.
    member max_results : ::Int32, "MaxResults"

    # For the first call to this list request, omit this value.
    #
    # When you request a list of objects, Resolver returns at most the
    # number of objects specified in `MaxResults`. If more objects are
    # available for retrieval, Resolver returns a `NextToken` value in the
    # response. To retrieve the next batch of objects, use the token that
    # was returned for the prior request in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFirewallDomainsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If objects are still available for retrieval, Resolver returns this
    # token in the response. To retrieve the next batch of objects, provide
    # this token in your next request.
    member next_token : ::String, "NextToken"

    # A list of the domains in the firewall domain list.
    #
    # This might be a partial list of the domains that you've defined in the
    # domain list. For 			information, see `MaxResults`.
    member domains : ::Array(::String), "Domains"

    define_shape_methods
  end

  # Optional filters and sort order for ListFirewallRuleDomains.
  class ListFirewallRuleDomainsQueryOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters the returned domains by review status. Valid values:
    #
    # - `OBSERVED` - DNS Firewall saw the domain in the VPCs' DNS traffic
    #   and listed it for your review. The look-back window seeds the
    #   initial observed domains. After that, a domain becomes observed when
    #   any DNS Firewall rule blocks a query for it from a VPC that uses the
    #   rule group, including rules in other rule groups, or when you remove
    #   it from the managed domain list with `REMOVE`. An observed domain
    #   can already be on the managed domain list, for example when a rule
    #   that is evaluated before the AutoAllowlist rule blocks it. An `ADD`
    #   request fails as a whole if any of its domains is already on the
    #   list, so check the list first by calling ListFirewallRuleDomains
    #   with `FirewallDomainListId`. The managed domain list returns each
    #   domain name with a trailing period (for example, `example.com.`),
    #   and the observed, allowed, and denied domains are returned without
    #   one (`example.com`), so remove the trailing period before you
    #   compare them. DNS Firewall keeps up to 10,000 domains in each status
    #   for a rule. While a status is full, a newly blocked domain might not
    #   be listed. Allowing or denying observed domains makes room, and so
    #   do observed domains that stop being queried. To find blocked domains
    #   that aren't listed, check your Resolver query logs. For more
    #   information, see [Considerations for Automated
    #   Allowlists](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/firewall-advanced-automated-allowlists.html#firewall-advanced-automated-allowlists-considerations)
    #   in the *Amazon Route 53 Developer Guide*. To keep observing new
    #   domains, place a rule that blocks the domains you haven't approved
    #   after the AutoAllowlist rule. Domains from the look-back period that
    #   keep being queried and aren't blocked move to `ALLOWED` about a day
    #   after DNS Firewall reads them from the look-back window. Observed
    #   domains can include domains that a threat protection rule blocked,
    #   and the response doesn't say which rule blocked a domain, so review
    #   them before you allow them. Place rules that block known threats
    #   before the AutoAllowlist rule in each VPC's rule evaluation order,
    #   so that an allowed domain can't bypass them.
    # - `ALLOWED` - DNS Firewall allowed queries for the domain, whether or
    #   not the domain is in the rule's managed domain list. A domain that
    #   you approve with the `ADD` operation of UpdateFirewallDomains is
    #   also listed as allowed. To get the domains in the managed domain
    #   list (the allowlist that the rule enforces), call
    #   ListFirewallRuleDomains with `FirewallDomainListId`. Names in the
    #   managed domain list end with a trailing period, and names returned
    #   for a status don't.
    # - `DENIED` - The domain was denied with the `DENY` operation of
    #   UpdateFirewallDomains, which also removes it from the managed domain
    #   list if it was there. A denied domain that is still queried and not
    #   blocked can move to `ALLOWED`.
    #
    # If you don't specify a value, the operation returns `OBSERVED`
    # domains.
    member domain_status : (AWS::Route53Resolver::FirewallDomainStatusFilter | ::String), "DomainStatus", converter: AWS::Route53Resolver::Converters::FirewallDomainStatusFilter

    # The attribute to sort the returned domains by. Valid values:
    #
    # - `TIME_ADDED` - The `AddedTime` of the domain.
    # - `DAILY_TOTAL` - The `Last24HourRequests` count.
    # - `TOTAL_REQUESTS` - The `TotalRequests` count.
    #
    # If you don't specify a value, the operation sorts by `TIME_ADDED`.
    member sort_by : (AWS::Route53Resolver::FirewallRuleDomainSortBy | ::String), "SortBy", converter: AWS::Route53Resolver::Converters::FirewallRuleDomainSortBy

    # The sort direction: `ASC` for ascending or `DESC` for descending. If
    # you don't specify a value, the operation sorts in descending order.
    member sort_order : (AWS::Route53Resolver::FirewallRuleDomainSortOrder | ::String), "SortOrder", converter: AWS::Route53Resolver::Converters::FirewallRuleDomainSortOrder

    # Returns only the domains whose name contains this substring.
    member domain_name_filter : ::String, "DomainNameFilter"

    define_shape_methods
  end

  class ListFirewallRuleDomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the firewall rule group that contains the
    # rule.
    member firewall_rule_group_id : ::String, "FirewallRuleGroupId", required: true

    # The threat protection ID that identifies an AutoAllowlist rule.
    # Provide this to list an AutoAllowlist rule's domains. Specify either
    # `FirewallThreatProtectionId` or `FirewallDomainListId`, but not both.
    member firewall_threat_protection_id : ::String, "FirewallThreatProtectionId"

    # The ID of the AutoAllowlist rule's managed domain list. Provide this
    # to list the domains that the rule currently allows. Only the
    # AutoAllowlist rule's managed domain list is accepted. In this mode,
    # each returned domain includes only `DomainName`, which ends with a
    # trailing period (for example, `example.com.`), and you can't specify
    # `QueryOptions`. Specify either `FirewallThreatProtectionId` or
    # `FirewallDomainListId`, but not both.
    member firewall_domain_list_id : ::String, "FirewallDomainListId"

    # Optional filters and sort order for the returned domains. If you don't
    # specify this, the operation returns the `OBSERVED` domains sorted by
    # `TIME_ADDED` in descending order. Valid only with
    # `FirewallThreatProtectionId`. See ListFirewallRuleDomainsQueryOptions.
    member query_options : AWS::Route53Resolver::ListFirewallRuleDomainsQueryOptions, "QueryOptions"

    # The maximum number of domains that you want to return in a single
    # call. If more domains remain than can be returned, the response
    # includes a `NextToken` value that you can use in a subsequent call to
    # get the next batch. The default is 100.
    member max_results : ::Int32, "MaxResults"

    # For the first call to this operation, omit this value. If more domains
    # remain than can be returned in a single call, the response includes a
    # `NextToken` value. In your next call, specify that value to get the
    # next batch of domains.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFirewallRuleDomainsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The domains for the rule. See FirewallRuleDomain.
    member domains : ::Array(AWS::Route53Resolver::FirewallRuleDomain), "Domains"

    # If more domains remain than were returned in this response, DNS
    # Firewall provides a `NextToken` value that you can use in a subsequent
    # call to get the next batch of domains.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFirewallRuleGroupAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the firewall rule group that you want to
    # retrieve the associations for. Leave this blank to retrieve
    # associations for any rule group.
    member firewall_rule_group_id : ::String, "FirewallRuleGroupId"

    # The unique identifier of the VPC that you want to retrieve the
    # associations for. Leave this blank to retrieve associations for any
    # VPC.
    member vpc_id : ::String, "VpcId"

    # The setting that determines the processing order of the rule group
    # among the rule 			groups that are associated with a single VPC. DNS
    # Firewall filters VPC traffic starting 			from the rule group with the
    # lowest numeric priority setting.
    member priority : ::Int32, "Priority"

    # The association `Status` setting that you want DNS Firewall to filter
    # on for the list. If you don't specify this, then DNS Firewall returns
    # all associations, regardless of status.
    member status : (AWS::Route53Resolver::FirewallRuleGroupAssociationStatus | ::String), "Status", converter: AWS::Route53Resolver::Converters::FirewallRuleGroupAssociationStatus

    # The maximum number of objects that you want Resolver to return for
    # this request. If more objects are available, in the response, Resolver
    # provides a `NextToken` value that you can use in a subsequent call to
    # get the next batch of objects.
    #
    # If you don't specify a value for `MaxResults`, Resolver returns up to
    # 100 objects.
    member max_results : ::Int32, "MaxResults"

    # For the first call to this list request, omit this value.
    #
    # When you request a list of objects, Resolver returns at most the
    # number of objects specified in `MaxResults`. If more objects are
    # available for retrieval, Resolver returns a `NextToken` value in the
    # response. To retrieve the next batch of objects, use the token that
    # was returned for the prior request in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFirewallRuleGroupAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If objects are still available for retrieval, Resolver returns this
    # token in the response. To retrieve the next batch of objects, provide
    # this token in your next request.
    member next_token : ::String, "NextToken"

    # A list of your firewall rule group associations.
    #
    # This might be a partial list of the associations that you have
    # defined. For information, see `MaxResults`.
    member firewall_rule_group_associations : ::Array(AWS::Route53Resolver::FirewallRuleGroupAssociation), "FirewallRuleGroupAssociations"

    define_shape_methods
  end

  class ListFirewallRuleGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of objects that you want Resolver to return for
    # this request. If more objects are available, in the response, Resolver
    # provides a `NextToken` value that you can use in a subsequent call to
    # get the next batch of objects.
    #
    # If you don't specify a value for `MaxResults`, Resolver returns up to
    # 100 objects.
    member max_results : ::Int32, "MaxResults"

    # For the first call to this list request, omit this value.
    #
    # When you request a list of objects, Resolver returns at most the
    # number of objects specified in `MaxResults`. If more objects are
    # available for retrieval, Resolver returns a `NextToken` value in the
    # response. To retrieve the next batch of objects, use the token that
    # was returned for the prior request in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFirewallRuleGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If objects are still available for retrieval, Resolver returns this
    # token in the response. To retrieve the next batch of objects, provide
    # this token in your next request.
    member next_token : ::String, "NextToken"

    # A list of your firewall rule groups.
    #
    # This might be a partial list of the rule groups that you have defined.
    # For information, see `MaxResults`.
    member firewall_rule_groups : ::Array(AWS::Route53Resolver::FirewallRuleGroupMetadata), "FirewallRuleGroups"

    define_shape_methods
  end

  class ListFirewallRuleTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional filter that restricts the response to a single
    # FirewallRuleType variant. Supported values:
    # `FirewallAdvancedContentCategory`, `FirewallAdvancedThreatCategory`,
    # `DnsThreatProtection`, and `PartnerThreatProtection`. If omitted,
    # definitions across all variants are returned.
    member rule_type : ::String, "RuleType"

    # The maximum number of objects that you want Resolver to return for
    # this request. If more objects are available, in the response, Resolver
    # provides a `NextToken` value that you can use in a subsequent call to
    # get the next batch of objects.
    member max_results : ::Int32, "MaxResults"

    # For the first call to this list request, omit this value. When you
    # request a list of objects, Resolver returns at most the number of
    # objects specified in `MaxResults`. If more objects are available for
    # retrieval, Resolver provides a `NextToken` value in the response. To
    # retrieve the next batch of objects, use the token that was returned
    # for the prior request in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFirewallRuleTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the available rule type definitions.
    member firewall_rule_types : ::Array(AWS::Route53Resolver::FirewallRuleTypeDefinition), "FirewallRuleTypes"

    # If objects are still available for retrieval, Resolver returns this
    # token in the response. To retrieve the next batch of objects, provide
    # this token in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFirewallRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the firewall rule group that you want to
    # retrieve the rules for.
    member firewall_rule_group_id : ::String, "FirewallRuleGroupId", required: true

    # Optional additional filter for the rules to retrieve.
    #
    # The setting that determines the processing order of the rules in a
    # rule group. DNS Firewall processes the rules in a rule group by order
    # of priority, starting from the lowest setting.
    member priority : ::Int32, "Priority"

    # Optional additional filter for the rules to retrieve.
    #
    # The action that DNS Firewall should take on a DNS query when it
    # matches one of the domains in the rule's domain list, or a threat in a
    # DNS Firewall Advanced rule:
    #
    # - `ALLOW` - Permit the request to go through. Not availabe for DNS
    #   Firewall Advanced rules.
    # - `ALERT` - Permit the request to go through but send an alert to the
    #   logs.
    # - `BLOCK` - Disallow the request. If this is specified, additional
    #   handling details are provided in the rule's `BlockResponse` setting.
    member action : (AWS::Route53Resolver::Action | ::String), "Action", converter: AWS::Route53Resolver::Converters::Action

    # The maximum number of objects that you want Resolver to return for
    # this request. If more objects are available, in the response, Resolver
    # provides a `NextToken` value that you can use in a subsequent call to
    # get the next batch of objects.
    #
    # If you don't specify a value for `MaxResults`, Resolver returns up to
    # 100 objects.
    member max_results : ::Int32, "MaxResults"

    # For the first call to this list request, omit this value.
    #
    # When you request a list of objects, Resolver returns at most the
    # number of objects specified in `MaxResults`. If more objects are
    # available for retrieval, Resolver returns a `NextToken` value in the
    # response. To retrieve the next batch of objects, use the token that
    # was returned for the prior request in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFirewallRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If objects are still available for retrieval, Resolver returns this
    # token in the response. To retrieve the next batch of objects, provide
    # this token in your next request.
    member next_token : ::String, "NextToken"

    # A list of the rules that you have defined.
    #
    # This might be a partial list of the firewall rules that you've
    # defined. For information, 			see `MaxResults`.
    member firewall_rules : ::Array(AWS::Route53Resolver::FirewallRule), "FirewallRules"

    define_shape_methods
  end

  class ListOutpostResolversRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Outpost.
    member outpost_arn : ::String, "OutpostArn"

    # The maximum number of Resolvers on the Outpost that you want to return
    # in the response to a 				`ListOutpostResolver` request. If you don't
    # specify a value for 				`MaxResults`, the request returns up to 100
    # Resolvers.
    member max_results : ::Int32, "MaxResults"

    # For the first `ListOutpostResolver` request, omit this value.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListOutpostResolversResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Resolvers on Outposts that were created by using the current
    # Amazon Web Services account, 		and that match the specified filters,
    # if any.
    member outpost_resolvers : ::Array(AWS::Route53Resolver::OutpostResolver), "OutpostResolvers"

    # If more than `MaxResults` Resolvers match the specified criteria, you
    # can submit another 		`ListOutpostResolver` request to get the next
    # group of results. In the next request, specify the value of
    # `NextToken` from the previous response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResolverConfigsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of Resolver configurations that you want to return
    # in the response to 			a `ListResolverConfigs` request. If you don't
    # specify a value for `MaxResults`, 			up to 100 Resolver configurations
    # are returned.
    member max_results : ::Int32, "MaxResults"

    # (Optional) If the current Amazon Web Services account has more than
    # `MaxResults` Resolver configurations, use 			`NextToken` to get the
    # second and subsequent pages of results.
    #
    # For the first `ListResolverConfigs` request, omit this value.
    #
    # For the second and subsequent requests, get the value of `NextToken`
    # from the previous response and 			specify that value for `NextToken`
    # in the request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResolverConfigsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If a response includes the last of the Resolver configurations that
    # are associated with the current Amazon Web Services account,
    # 			`NextToken` doesn't appear in the response.
    #
    # If a response doesn't include the last of the configurations, you can
    # get more configurations by submitting another 			`ListResolverConfigs`
    # request. 			Get the value of `NextToken` that Amazon Route 53
    # returned in the previous response and include it in 			`NextToken` in
    # the next request.
    member next_token : ::String, "NextToken"

    # An array that contains one `ResolverConfigs` element for each Resolver
    # configuration that is associated 			with the current Amazon Web
    # Services account.
    member resolver_configs : ::Array(AWS::Route53Resolver::ResolverConfig), "ResolverConfigs"

    define_shape_methods
  end

  class ListResolverDnssecConfigsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # *Optional*: An integer that specifies the maximum number of DNSSEC
    # configuration results that you want Amazon Route 53 to return. 			If
    # you don't specify a value for `MaxResults`, Route 53 returns up to 100
    # configuration per page.
    member max_results : ::Int32, "MaxResults"

    # (Optional) If the current Amazon Web Services account has more than
    # `MaxResults` DNSSEC configurations, use `NextToken` 			to get the
    # second and subsequent pages of results.
    #
    # For the first `ListResolverDnssecConfigs` request, omit this value.
    #
    # For the second and subsequent requests, get the value of `NextToken`
    # from the previous response and specify that value 			for `NextToken`
    # in the request.
    member next_token : ::String, "NextToken"

    # An optional specification to return a subset of objects.
    member filters : ::Array(AWS::Route53Resolver::Filter), "Filters"

    define_shape_methods
  end

  class ListResolverDnssecConfigsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If a response includes the last of the DNSSEC configurations that are
    # associated with the current Amazon Web Services account,
    # 			`NextToken` doesn't appear in the response.
    #
    # If a response doesn't include the last of the configurations, you can
    # get more configurations by submitting another
    # 			[ListResolverDnssecConfigs](https://docs.aws.amazon.com/Route53/latest/APIReference/API_ListResolverDnssecConfigs.html)
    # 			request. Get the value of `NextToken` that Amazon Route 53 returned
    # in the previous response and include it in 			`NextToken` in the next
    # request.
    member next_token : ::String, "NextToken"

    # An array that contains one
    # 			[ResolverDnssecConfig](https://docs.aws.amazon.com/Route53/latest/APIReference/API_ResolverDnssecConfig.html)
    # element 			for each configuration for DNSSEC validation that is
    # associated with the current Amazon Web Services account. 			 It
    # doesn't contain disabled DNSSEC configurations for the resource.
    member resolver_dnssec_configs : ::Array(AWS::Route53Resolver::ResolverDnssecConfig), "ResolverDnssecConfigs"

    define_shape_methods
  end

  class ListResolverEndpointIpAddressesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Resolver endpoint that you want to get IP addresses for.
    member resolver_endpoint_id : ::String, "ResolverEndpointId", required: true

    # The maximum number of IP addresses that you want to return in the
    # response to a `ListResolverEndpointIpAddresses` request. 			If you
    # don't specify a value for `MaxResults`, Resolver returns up to 100 IP
    # addresses.
    member max_results : ::Int32, "MaxResults"

    # For the first `ListResolverEndpointIpAddresses` request, omit this
    # value.
    #
    # If the specified Resolver endpoint has more than `MaxResults` IP
    # addresses, you can submit another 			`ListResolverEndpointIpAddresses`
    # request to get the next group of IP addresses. In the next request,
    # specify the value of 			`NextToken` from the previous response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResolverEndpointIpAddressesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the specified endpoint has more than `MaxResults` IP addresses, you
    # can submit another 			`ListResolverEndpointIpAddresses` request to get
    # the next group of IP addresses. In the next request, 			specify the
    # value of `NextToken` from the previous response.
    member next_token : ::String, "NextToken"

    # The value that you specified for `MaxResults` in the request.
    member max_results : ::Int32, "MaxResults"

    # Information about the IP addresses in your VPC that DNS queries
    # originate from (for outbound endpoints) or that you forward 			DNS
    # queries to (for inbound endpoints).
    member ip_addresses : ::Array(AWS::Route53Resolver::IpAddressResponse), "IpAddresses"

    define_shape_methods
  end

  class ListResolverEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of Resolver endpoints that you want to return in
    # the response to a `ListResolverEndpoints` request. 			If you don't
    # specify a value for `MaxResults`, Resolver returns up to 100 Resolver
    # endpoints.
    member max_results : ::Int32, "MaxResults"

    # For the first `ListResolverEndpoints` request, omit this value.
    #
    # If you have more than `MaxResults` Resolver endpoints, you can submit
    # another `ListResolverEndpoints` request 			to get the next group of
    # Resolver endpoints. In the next request, specify the value of
    # `NextToken` from the previous response.
    member next_token : ::String, "NextToken"

    # An optional specification to return a subset of Resolver endpoints,
    # such as all inbound Resolver endpoints.
    #
    # **Note:**
    #
    # If you submit a second or subsequent `ListResolverEndpoints` request
    # and specify the `NextToken` parameter, 			you must use the same values
    # for `Filters`, if any, as in the previous request.
    member filters : ::Array(AWS::Route53Resolver::Filter), "Filters"

    define_shape_methods
  end

  class ListResolverEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If more than `MaxResults` IP addresses match the specified criteria,
    # you can submit another `ListResolverEndpoint` request 			to get the
    # next group of results. In the next request, specify the value of
    # `NextToken` from the previous response.
    member next_token : ::String, "NextToken"

    # The value that you specified for `MaxResults` in the request.
    member max_results : ::Int32, "MaxResults"

    # The Resolver endpoints that were created by using the current Amazon
    # Web Services account, and that match the specified filters, if any.
    member resolver_endpoints : ::Array(AWS::Route53Resolver::ResolverEndpoint), "ResolverEndpoints"

    define_shape_methods
  end

  class ListResolverQueryLogConfigAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of query logging associations that you want to
    # return in the response to a `ListResolverQueryLogConfigAssociations`
    # request. 			If you don't specify a value for `MaxResults`, Resolver
    # returns up to 100 query logging associations.
    member max_results : ::Int32, "MaxResults"

    # For the first `ListResolverQueryLogConfigAssociations` request, omit
    # this value.
    #
    # If there are more than `MaxResults` query logging associations that
    # match the values that you specify for `Filters`, 			you can submit
    # another `ListResolverQueryLogConfigAssociations` request to get the
    # next group of associations. In the next request, specify the value of
    # 			`NextToken` from the previous response.
    member next_token : ::String, "NextToken"

    # An optional specification to return a subset of query logging
    # associations.
    #
    # **Note:**
    #
    # If you submit a second or subsequent
    # `ListResolverQueryLogConfigAssociations` request and specify the
    # `NextToken` parameter, 				you must use the same values for `Filters`,
    # if any, as in the previous request.
    member filters : ::Array(AWS::Route53Resolver::Filter), "Filters"

    # The element that you want Resolver to sort query logging associations
    # by.
    #
    # **Note:**
    #
    # If you submit a second or subsequent
    # `ListResolverQueryLogConfigAssociations` request and specify the
    # `NextToken` parameter, 				you must use the same value for `SortBy`,
    # if any, as in the previous request.
    #
    # Valid values include the following elements:
    #
    # - `CreationTime`: The ID of the query logging association.
    # - `Error`: If the value of `Status` is `FAILED`, the value of `Error`
    #   indicates the cause: `DESTINATION_NOT_FOUND`: The specified
    #   destination (for example, an Amazon S3 bucket) was deleted.
    # - `ACCESS_DENIED`: Permissions don't allow sending logs to the
    #   destination.
    #
    # If `Status` is a value other than `FAILED`, `ERROR` is null.
    #
    # `Id`: The ID of the query logging association
    #
    # `ResolverQueryLogConfigId`: The ID of the query logging configuration
    #
    # `ResourceId`: The ID of the VPC that is associated with the query
    # logging configuration
    #
    # `Status`: The current status of the configuration. Valid values
    # include the following:
    #
    # - `CREATING`: Resolver is creating an association between an Amazon
    #   VPC and a query logging configuration.
    # - `CREATED`: The association between an Amazon VPC and a query logging
    #   configuration was successfully created. Resolver is logging queries
    #   that originate in the specified VPC.
    # - `DELETING`: Resolver is deleting this query logging association.
    # - `FAILED`: Resolver either couldn't create or couldn't delete the
    #   query logging association. Here are two common causes: The specified
    #   destination (for example, an Amazon S3 bucket) was deleted.
    # - Permissions don't allow sending logs to the destination.
    member sort_by : ::String, "SortBy"

    # If you specified a value for `SortBy`, the order that you want query
    # logging associations to be listed in, 			`ASCENDING` or `DESCENDING`.
    #
    # **Note:**
    #
    # If you submit a second or subsequent
    # `ListResolverQueryLogConfigAssociations` request and specify the
    # `NextToken` parameter, 				you must use the same value for
    # `SortOrder`, if any, as in the previous request.
    member sort_order : (AWS::Route53Resolver::SortOrder | ::String), "SortOrder", converter: AWS::Route53Resolver::Converters::SortOrder

    define_shape_methods
  end

  class ListResolverQueryLogConfigAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If there are more than `MaxResults` query logging associations, you
    # can submit another `ListResolverQueryLogConfigAssociations` request
    # 			to get the next group of associations. In the next request, specify
    # the value of `NextToken` from the previous response.
    member next_token : ::String, "NextToken"

    # The total number of query logging associations that were created by
    # the current account in the specified Region. This count can differ
    # from the 			number of associations that are returned in a
    # `ListResolverQueryLogConfigAssociations` response, depending on the
    # values that you specify 			in the request.
    member total_count : ::Int32, "TotalCount", default: 0

    # The total number of query logging associations that were created by
    # the current account in the specified Region and that match the filters
    # 			that were specified in the `ListResolverQueryLogConfigAssociations`
    # request. For the total number of associations that were created by the
    # 			current account in the specified Region, see `TotalCount`.
    member total_filtered_count : ::Int32, "TotalFilteredCount", default: 0

    # A list that contains one `ResolverQueryLogConfigAssociations` element
    # for each query logging association that matches the 			values that you
    # specified for `Filter`.
    member resolver_query_log_config_associations : ::Array(AWS::Route53Resolver::ResolverQueryLogConfigAssociation), "ResolverQueryLogConfigAssociations"

    define_shape_methods
  end

  class ListResolverQueryLogConfigsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of query logging configurations that you want to
    # return in the response to a `ListResolverQueryLogConfigs` request.
    # 			If you don't specify a value for `MaxResults`, Resolver returns up
    # to 100 query logging configurations.
    member max_results : ::Int32, "MaxResults"

    # For the first `ListResolverQueryLogConfigs` request, omit this value.
    #
    # If there are more than `MaxResults` query logging configurations that
    # match the values that you specify for `Filters`, 			you can submit
    # another `ListResolverQueryLogConfigs` request to get the next group of
    # configurations. In the next request, specify the value of
    # 			`NextToken` from the previous response.
    member next_token : ::String, "NextToken"

    # An optional specification to return a subset of query logging
    # configurations.
    #
    # **Note:**
    #
    # If you submit a second or subsequent `ListResolverQueryLogConfigs`
    # request and specify the `NextToken` parameter, 				you must use the
    # same values for `Filters`, if any, as in the previous request.
    member filters : ::Array(AWS::Route53Resolver::Filter), "Filters"

    # The element that you want Resolver to sort query logging
    # configurations by.
    #
    # **Note:**
    #
    # If you submit a second or subsequent `ListResolverQueryLogConfigs`
    # request and specify the `NextToken` parameter, 				you must use the
    # same value for `SortBy`, if any, as in the previous request.
    #
    # Valid values include the following elements:
    #
    # - `Arn`: The ARN of the query logging configuration
    # - `AssociationCount`: The number of VPCs that are associated with the
    #   specified configuration
    # - `CreationTime`: The date and time that Resolver returned when the
    #   configuration was created
    # - `CreatorRequestId`: The value that was specified for
    #   `CreatorRequestId` when the configuration was created
    # - `DestinationArn`: The location that logs are sent to
    # - `Id`: The ID of the configuration
    # - `Name`: The name of the configuration
    # - `OwnerId`: The Amazon Web Services account number of the account
    #   that created the configuration
    # - `ShareStatus`: Whether the configuration is shared with other Amazon
    #   Web Services accounts or shared with the current account by another
    #   Amazon Web Services account. Sharing is configured through Resource
    #   Access Manager (RAM).
    # - `Status`: The current status of the configuration. Valid values
    #   include the following: `CREATING`: Resolver is creating the query
    #   logging configuration.
    # - `CREATED`: The query logging configuration was successfully created.
    #   Resolver is logging queries that originate in the specified VPC.
    # - `DELETING`: Resolver is deleting this query logging configuration.
    # - `FAILED`: Resolver either couldn't create or couldn't delete the
    #   query logging configuration. Here are two common causes: The
    #   specified destination (for example, an Amazon S3 bucket) was
    #   deleted.
    # - Permissions don't allow sending logs to the destination.
    member sort_by : ::String, "SortBy"

    # If you specified a value for `SortBy`, the order that you want query
    # logging configurations to be listed in, 			`ASCENDING` or
    # `DESCENDING`.
    #
    # **Note:**
    #
    # If you submit a second or subsequent `ListResolverQueryLogConfigs`
    # request and specify the `NextToken` parameter, 				you must use the
    # same value for `SortOrder`, if any, as in the previous request.
    member sort_order : (AWS::Route53Resolver::SortOrder | ::String), "SortOrder", converter: AWS::Route53Resolver::Converters::SortOrder

    define_shape_methods
  end

  class ListResolverQueryLogConfigsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If there are more than `MaxResults` query logging configurations, you
    # can submit another `ListResolverQueryLogConfigs` request 			to get the
    # next group of configurations. In the next request, specify the value
    # of `NextToken` from the previous response.
    member next_token : ::String, "NextToken"

    # The total number of query logging configurations that were created by
    # the current account in the specified Region. This count can differ
    # from the 			number of query logging configurations that are returned
    # in a `ListResolverQueryLogConfigs` response, depending on the values
    # that you specify 			in the request.
    member total_count : ::Int32, "TotalCount", default: 0

    # The total number of query logging configurations that were created by
    # the current account in the specified Region and that match the filters
    # 			that were specified in the `ListResolverQueryLogConfigs` request.
    # For the total number of query logging configurations that were created
    # by the 			current account in the specified Region, see `TotalCount`.
    member total_filtered_count : ::Int32, "TotalFilteredCount", default: 0

    # A list that contains one `ResolverQueryLogConfig` element for each
    # query logging configuration that matches the 			values that you
    # specified for `Filter`.
    member resolver_query_log_configs : ::Array(AWS::Route53Resolver::ResolverQueryLogConfig), "ResolverQueryLogConfigs"

    define_shape_methods
  end

  class ListResolverRuleAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of rule associations that you want to return in the
    # response to a `ListResolverRuleAssociations` request. 			If you don't
    # specify a value for `MaxResults`, Resolver returns up to 100 rule
    # associations.
    member max_results : ::Int32, "MaxResults"

    # For the first `ListResolverRuleAssociation` request, omit this value.
    #
    # If you have more than `MaxResults` rule associations, you can submit
    # another `ListResolverRuleAssociation` request 			to get the next group
    # of rule associations. In the next request, specify the value of
    # `NextToken` from the previous response.
    member next_token : ::String, "NextToken"

    # An optional specification to return a subset of Resolver rules, such
    # as Resolver rules that are associated with the same VPC ID.
    #
    # **Note:**
    #
    # If you submit a second or subsequent `ListResolverRuleAssociations`
    # request and specify the `NextToken` parameter, 			you must use the
    # same values for `Filters`, if any, as in the previous request.
    member filters : ::Array(AWS::Route53Resolver::Filter), "Filters"

    define_shape_methods
  end

  class ListResolverRuleAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If more than `MaxResults` rule associations match the specified
    # criteria, you can submit another 			`ListResolverRuleAssociation`
    # request to get the next group of results. In the next request, specify
    # the value of 			`NextToken` from the previous response.
    member next_token : ::String, "NextToken"

    # The value that you specified for `MaxResults` in the request.
    member max_results : ::Int32, "MaxResults"

    # The associations that were created between Resolver rules and VPCs
    # using the current Amazon Web Services account, and that match the
    # 			specified filters, if any.
    member resolver_rule_associations : ::Array(AWS::Route53Resolver::ResolverRuleAssociation), "ResolverRuleAssociations"

    define_shape_methods
  end

  class ListResolverRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of Resolver rules that you want to return in the
    # response to a `ListResolverRules` request. 			If you don't specify a
    # value for `MaxResults`, Resolver returns up to 100 Resolver rules.
    member max_results : ::Int32, "MaxResults"

    # For the first `ListResolverRules` request, omit this value.
    #
    # If you have more than `MaxResults` Resolver rules, you can submit
    # another `ListResolverRules` request 			to get the next group of
    # Resolver rules. In the next request, specify the value of `NextToken`
    # from the previous response.
    member next_token : ::String, "NextToken"

    # An optional specification to return a subset of Resolver rules, such
    # as all Resolver rules that are associated with the same Resolver
    # endpoint.
    #
    # **Note:**
    #
    # If you submit a second or subsequent `ListResolverRules` request and
    # specify the `NextToken` parameter, 			you must use the same values for
    # `Filters`, if any, as in the previous request.
    member filters : ::Array(AWS::Route53Resolver::Filter), "Filters"

    define_shape_methods
  end

  class ListResolverRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If more than `MaxResults` Resolver rules match the specified criteria,
    # you can submit another 			`ListResolverRules` request to get the next
    # group of results. In the next request, specify the value of
    # 			`NextToken` from the previous response.
    member next_token : ::String, "NextToken"

    # The value that you specified for `MaxResults` in the request.
    member max_results : ::Int32, "MaxResults"

    # The Resolver rules that were created using the current Amazon Web
    # Services account and that match the specified filters, if any.
    member resolver_rules : ::Array(AWS::Route53Resolver::ResolverRule), "ResolverRules"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the resource that you want to list
    # tags for.
    member resource_arn : ::String, "ResourceArn", required: true

    # The maximum number of tags that you want to return in the response to
    # a `ListTagsForResource` request. 			If you don't specify a value for
    # `MaxResults`, Resolver returns up to 100 tags.
    member max_results : ::Int32, "MaxResults"

    # For the first `ListTagsForResource` request, omit this value.
    #
    # If you have more than `MaxResults` tags, you can submit another
    # `ListTagsForResource` request 			to get the next group of tags for the
    # resource. In the next request, specify the value of `NextToken` from
    # the previous response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags that are associated with the resource that you specified in
    # the `ListTagsForResource` request.
    member tags : ::Array(AWS::Route53Resolver::Tag), "Tags"

    # If more than `MaxResults` tags match the specified criteria, you can
    # submit another 			`ListTagsForResource` request to get the next group
    # of results. In the next request, specify the value of 			`NextToken`
    # from the previous response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::MutationProtectionStatus, MutationProtectionStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # A complex type that contains settings for an existing Resolver on an
  # Outpost.
  class OutpostResolver
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN (Amazon Resource Name) for the Resolver on an Outpost.
    member arn : ::String, "Arn"

    # The date and time that the Outpost Resolver was created, in Unix time
    # format and Coordinated Universal Time (UTC).
    member creation_time : ::String, "CreationTime"

    # The date and time that the Outpost Resolver was modified, in Unix time
    # format and Coordinated Universal Time (UTC).
    member modification_time : ::String, "ModificationTime"

    # A unique string that identifies the request that created the Resolver
    # endpoint. 		The `CreatorRequestId` allows failed requests to be
    # retried without the risk of running the operation twice.
    member creator_request_id : ::String, "CreatorRequestId"

    # The ID of the Resolver on Outpost.
    member id : ::String, "Id"

    # Amazon EC2 instance count for the Resolver on the Outpost.
    member instance_count : ::Int32, "InstanceCount"

    # The Amazon EC2 instance type.
    member preferred_instance_type : ::String, "PreferredInstanceType"

    # Name of the Resolver.
    member name : ::String, "Name"

    # Status of the Resolver.
    member status : (AWS::Route53Resolver::OutpostResolverStatus | ::String), "Status", converter: AWS::Route53Resolver::Converters::OutpostResolverStatus

    # A detailed description of the Resolver.
    member status_message : ::String, "StatusMessage"

    # The ARN (Amazon Resource Name) for the Outpost.
    member outpost_arn : ::String, "OutpostArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::OutpostResolverStatus, OutpostResolverStatus,
    {Creating, "CREATING", ""},
    {Operational, "OPERATIONAL", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {ActionNeeded, "ACTION_NEEDED", ""},
    {FailedCreation, "FAILED_CREATION", ""},
    {FailedDeletion, "FAILED_DELETION", ""},
  )

  # The configuration for a partner threat-protection rule. To enumerate the
  # partners available in your account, call ListFirewallRuleTypes with
  # `RuleType` set to `PartnerThreatProtection` — each returned
  # FirewallRuleTypeDefinition includes a SubscriptionInfo identifying the
  # Amazon Web Services Marketplace product that backs it.
  class PartnerThreatProtectionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the partner threat-protection product, exactly as
    # returned in the `Value` field of a FirewallRuleTypeDefinition with
    # `RuleType` set to `PartnerThreatProtection`. The calling account must
    # hold an active Amazon Web Services Marketplace subscription to this
    # product.
    member partner : ::String, "Partner", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::Protocol, Protocol,
    {Doh, "DoH", ""},
    {Do53, "Do53", ""},
    {Dohfips, "DoH-FIPS", ""},
  )

  class PutFirewallRuleGroupPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN (Amazon Resource Name) for the rule group that you want to
    # share.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The Identity and Access Management (Amazon Web Services IAM) policy to
    # attach to the rule group.
    member firewall_rule_group_policy : ::String, "FirewallRuleGroupPolicy", required: true

    define_shape_methods
  end

  class PutFirewallRuleGroupPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member return_value : ::Bool, "ReturnValue", default: false

    define_shape_methods
  end

  class PutResolverQueryLogConfigPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the account that you want to share
    # rules with.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # An Identity and Access Management policy statement that lists the
    # query logging configurations that you want to share with another
    # Amazon Web Services account 			and the operations that you want the
    # account to be able to perform. You can specify the following
    # operations in the `Actions` section 			of the statement:
    #
    # - `route53resolver:AssociateResolverQueryLogConfig`
    # - `route53resolver:DisassociateResolverQueryLogConfig`
    # - `route53resolver:ListResolverQueryLogConfigs`
    #
    # In the `Resource` section of the statement, you specify the ARNs for
    # the query logging configurations that you want to share 			with the
    # account that you specified in `Arn`.
    member resolver_query_log_config_policy : ::String, "ResolverQueryLogConfigPolicy", required: true

    define_shape_methods
  end

  # The response to a `PutResolverQueryLogConfigPolicy` request.
  class PutResolverQueryLogConfigPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Whether the `PutResolverQueryLogConfigPolicy` request was successful.
    member return_value : ::Bool, "ReturnValue", default: false

    define_shape_methods
  end

  class PutResolverRulePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the rule that you want to share with
    # another account.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # An Identity and Access Management policy statement that lists the
    # rules that you want to share with another Amazon Web Services account
    # and the operations that you want the account 			to be able to perform.
    # You can specify the following operations in the `Action` section of
    # the statement:
    #
    # - `route53resolver:GetResolverRule`
    # - `route53resolver:AssociateResolverRule`
    # - `route53resolver:DisassociateResolverRule`
    # - `route53resolver:ListResolverRules`
    # - `route53resolver:ListResolverRuleAssociations`
    #
    # In the `Resource` section of the statement, specify the ARN for the
    # rule that you want to share with another account. Specify the same ARN
    # 			that you specified in `Arn`.
    member resolver_rule_policy : ::String, "ResolverRulePolicy", required: true

    define_shape_methods
  end

  # The response to a `PutResolverRulePolicy` request.
  class PutResolverRulePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Whether the `PutResolverRulePolicy` request was successful.
    member return_value : ::Bool, "ReturnValue", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::ResolverAutodefinedReverseStatus, ResolverAutodefinedReverseStatus,
    {Enabling, "ENABLING", ""},
    {Enabled, "ENABLED", ""},
    {Disabling, "DISABLING", ""},
    {Disabled, "DISABLED", ""},
    {UpdatingToUseLocalResourceSetting, "UPDATING_TO_USE_LOCAL_RESOURCE_SETTING", ""},
    {UseLocalResourceSetting, "USE_LOCAL_RESOURCE_SETTING", ""},
  )

  # A complex type that contains information about a Resolver configuration
  # for a VPC.
  class ResolverConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID for the Resolver configuration.
    member id : ::String, "Id"

    # The ID of the Amazon Virtual Private Cloud VPC or a Route 53 Profile
    # that you're configuring Resolver for.
    member resource_id : ::String, "ResourceId"

    # The owner account ID of the Amazon Virtual Private Cloud VPC.
    member owner_id : ::String, "OwnerId"

    # The status of whether or not the Resolver will create autodefined
    # rules for reverse DNS 			lookups. This is enabled by default. The
    # status can be one of following:
    #
    # - **ENABLING:** Autodefined rules for reverse DNS lookups are being
    #   enabled but are not complete.
    # - **ENABLED:** Autodefined rules for reverse DNS lookups are enabled.
    # - **DISABLING:** Autodefined rules for reverse DNS lookups are being
    #   disabled but are not complete.
    # - **DISABLED:** Autodefined rules for reverse DNS lookups are
    #   disabled.
    member autodefined_reverse : (AWS::Route53Resolver::ResolverAutodefinedReverseStatus | ::String), "AutodefinedReverse", converter: AWS::Route53Resolver::Converters::ResolverAutodefinedReverseStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::ResolverDNSSECValidationStatus, ResolverDNSSECValidationStatus,
    {Enabling, "ENABLING", ""},
    {Enabled, "ENABLED", ""},
    {Disabling, "DISABLING", ""},
    {Disabled, "DISABLED", ""},
    {UpdateToUseLocalResourceSetting, "UPDATING_TO_USE_LOCAL_RESOURCE_SETTING", ""},
    {UseLocalResourceSetting, "USE_LOCAL_RESOURCE_SETTING", ""},
  )

  # A complex type that contains information about a configuration for
  # DNSSEC validation.
  class ResolverDnssecConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID for a configuration for DNSSEC validation.
    member id : ::String, "Id"

    # The owner account ID of the virtual private cloud (VPC) for a
    # configuration for DNSSEC validation.
    member owner_id : ::String, "OwnerId"

    # The ID of the virtual private cloud (VPC) that you're configuring the
    # DNSSEC validation status for.
    member resource_id : ::String, "ResourceId"

    # The validation status for a DNSSEC configuration. The status can be
    # one of the following:
    #
    # - **ENABLING:** DNSSEC validation is being enabled but is not
    #   complete.
    # - **ENABLED:** DNSSEC validation is enabled.
    # - **DISABLING:** DNSSEC validation is being disabled but is not
    #   complete.
    # - **DISABLED** DNSSEC validation is disabled.
    member validation_status : (AWS::Route53Resolver::ResolverDNSSECValidationStatus | ::String), "ValidationStatus", converter: AWS::Route53Resolver::Converters::ResolverDNSSECValidationStatus

    define_shape_methods
  end

  # In the response to a
  # 			[CreateResolverEndpoint](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_CreateResolverEndpoint.html),
  # 			[DeleteResolverEndpoint](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_DeleteResolverEndpoint.html),
  # 			[GetResolverEndpoint](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_GetResolverEndpoint.html),
  # 			Updates the name, or ResolverEndpointType for an endpoint, 			or
  # 			[UpdateResolverEndpoint](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_UpdateResolverEndpoint.html)
  # 			request, a complex type that contains settings for an existing
  # inbound or outbound Resolver endpoint.
  class ResolverEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Resolver endpoint.
    member id : ::String, "Id"

    # A unique string that identifies the request that created the Resolver
    # endpoint. The 				`CreatorRequestId` allows failed requests to be
    # retried without the risk 			of running the operation twice.
    member creator_request_id : ::String, "CreatorRequestId"

    # The ARN (Amazon Resource Name) for the Resolver endpoint.
    member arn : ::String, "Arn"

    # The name that you assigned to the Resolver endpoint when you submitted
    # a
    # 			[CreateResolverEndpoint](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_CreateResolverEndpoint.html)
    # 			request.
    member name : ::String, "Name"

    # The ID of one or more security groups that control access to this VPC.
    # The security group must include one or more inbound rules 			(for
    # inbound endpoints) or outbound rules (for outbound endpoints). Inbound
    # and outbound rules must allow TCP and UDP access. 			For inbound
    # access, open port 53. For outbound access, open the port that you're
    # using for DNS queries on your network.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    # Indicates whether the Resolver endpoint allows inbound or outbound DNS
    # queries:
    #
    # - `INBOUND`: allows DNS queries to your VPC from your network
    # - `OUTBOUND`: allows DNS queries from your VPC to your network
    # - `INBOUND_DELEGATION`: Resolver delegates queries to Route 53 private
    #   hosted zones from your network.
    member direction : (AWS::Route53Resolver::ResolverEndpointDirection | ::String), "Direction", converter: AWS::Route53Resolver::Converters::ResolverEndpointDirection

    # The number of IP addresses that the Resolver endpoint can use for DNS
    # queries.
    member ip_address_count : ::Int32, "IpAddressCount"

    # The ID of the VPC that you want to create the Resolver endpoint in.
    member host_vpc_id : ::String, "HostVPCId"

    # A code that specifies the current status of the Resolver endpoint.
    # Valid values include the following:
    #
    # - `CREATING`: Resolver is creating and configuring one or more Amazon
    #   VPC network interfaces for this endpoint.
    # - `OPERATIONAL`: The Amazon VPC network interfaces for this endpoint
    #   are correctly configured and able to pass inbound or outbound DNS
    #   queries between your network and Resolver.
    # - `UPDATING`: Resolver is associating or disassociating one or more
    #   network interfaces with this endpoint.
    # - `AUTO_RECOVERING`: Resolver is trying to recover one or more of the
    #   network interfaces that are associated with this endpoint. During
    #   the recovery process, the endpoint functions with limited capacity
    #   because of the limit on the number of DNS queries per IP address
    #   (per network interface). For the current limit, see [Limits on Route
    #   53
    #   Resolver](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/DNSLimitations.html#limits-api-entities-resolver).
    # - `ACTION_NEEDED`: This endpoint is unhealthy, and Resolver can't
    #   automatically recover it. To resolve the problem, we recommend that
    #   you check each IP address that you associated with the endpoint. For
    #   each IP address that isn't available, add another IP address and
    #   then delete the IP address that isn't available. (An endpoint must
    #   always include at least two IP addresses.) A status of
    #   `ACTION_NEEDED` can have a variety of causes. Here are two common
    #   causes: One or more of the network interfaces that are associated
    #   with the endpoint were deleted using Amazon VPC.
    # - The network interface couldn't be created for some reason that's
    #   outside the control of Resolver.
    #
    # `DELETING`: Resolver is deleting this endpoint and the associated
    # network interfaces.
    member status : (AWS::Route53Resolver::ResolverEndpointStatus | ::String), "Status", converter: AWS::Route53Resolver::Converters::ResolverEndpointStatus

    # A detailed description of the status of the Resolver endpoint.
    member status_message : ::String, "StatusMessage"

    # The date and time that the endpoint was created, in Unix time format
    # and Coordinated Universal Time (UTC).
    member creation_time : ::String, "CreationTime"

    # The date and time that the endpoint was last modified, in Unix time
    # format and Coordinated Universal Time (UTC).
    member modification_time : ::String, "ModificationTime"

    # The ARN (Amazon Resource Name) for the Outpost.
    member outpost_arn : ::String, "OutpostArn"

    # The Amazon EC2 instance type.
    member preferred_instance_type : ::String, "PreferredInstanceType"

    # The Resolver endpoint IP address type.
    member resolver_endpoint_type : (AWS::Route53Resolver::ResolverEndpointType | ::String), "ResolverEndpointType", converter: AWS::Route53Resolver::Converters::ResolverEndpointType

    # Protocols used for the endpoint. DoH-FIPS is applicable for a default
    # inbound endpoints only.
    #
    # For an inbound endpoint you can apply the protocols as follows:
    #
    # - Do53 and DoH in combination.
    # - Do53 and DoH-FIPS in combination.
    # - Do53 alone.
    # - DoH alone.
    # - DoH-FIPS alone.
    # - None, which is treated as Do53.
    #
    # For a delegation inbound endpoint you can use Do53 only.
    #
    # For an outbound endpoint you can apply the protocols as follows:
    #
    # - Do53 and DoH in combination.
    # - Do53 alone.
    # - DoH alone.
    # - None, which is treated as Do53.
    member protocols : ::Array((AWS::Route53Resolver::Protocol | ::String)), "Protocols", converter: ::JSON::ArrayConverter(AWS::Route53Resolver::Converters::Protocol)

    # Indicates whether RNI enhanced metrics are enabled for the Resolver
    # endpoint. 		When enabled, one-minute granular metrics are published in
    # CloudWatch for each RNI associated with this endpoint. 		When
    # disabled, these metrics are not published.
    member rni_enhanced_metrics_enabled : ::Bool, "RniEnhancedMetricsEnabled"

    # Indicates whether target name server metrics are enabled for the
    # outbound Resolver endpoint. 		When enabled, one-minute granular
    # metrics are published in CloudWatch for each target name server
    # associated with this endpoint. 		When disabled, these metrics are not
    # published. This feature is not supported for inbound Resolver
    # endpoint.
    member target_name_server_metrics_enabled : ::Bool, "TargetNameServerMetricsEnabled"

    # Indicates whether DNS64 is enabled for the inbound Resolver endpoint.
    # When `true`, Route 53 Resolver 			synthesizes AAAA (IPv6) records for
    # IPv4-only services by prepending the `64:ff9b::/96` prefix to the IPv4
    # address.
    member dns64_enabled : ::Bool, "Dns64Enabled"

    # Indicates whether IPv6 internet access is enabled for the outbound
    # Resolver endpoint. When `true`, 			the endpoint elastic network
    # interfaces (ENIs) can forward DNS queries to public IPv6 targets
    # through an internet gateway.
    member ipv6_internet_access_enabled : ::Bool, "Ipv6InternetAccessEnabled"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::ResolverEndpointDirection, ResolverEndpointDirection,
    {Inbound, "INBOUND", ""},
    {Outbound, "OUTBOUND", ""},
    {InboundDelegation, "INBOUND_DELEGATION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::ResolverEndpointStatus, ResolverEndpointStatus,
    {Creating, "CREATING", ""},
    {Operational, "OPERATIONAL", ""},
    {Updating, "UPDATING", ""},
    {AutoRecovering, "AUTO_RECOVERING", ""},
    {ActionNeeded, "ACTION_NEEDED", ""},
    {Deleting, "DELETING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::ResolverEndpointType, ResolverEndpointType,
    {Ipv6, "IPV6", ""},
    {Ipv4, "IPV4", ""},
    {Dualstack, "DUALSTACK", ""},
  )

  # In the response to a
  # 			[CreateResolverQueryLogConfig](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_CreateResolverQueryLogConfig.html),
  # 			[DeleteResolverQueryLogConfig](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_DeleteResolverQueryLogConfig.html),
  # 			[GetResolverQueryLogConfig](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_GetResolverQueryLogConfig.html),
  # 			or
  # 			[ListResolverQueryLogConfigs](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ListResolverQueryLogConfigs.html)
  # 			request, a complex type that contains settings for one query logging
  # configuration.
  class ResolverQueryLogConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID for the query logging configuration.
    member id : ::String, "Id"

    # The Amazon Web Services account ID for the account that created the
    # query logging configuration.
    member owner_id : ::String, "OwnerId"

    # The status of the specified query logging configuration. Valid values
    # include the following:
    #
    # - `CREATING`: Resolver is creating the query logging configuration.
    # - `CREATED`: The query logging configuration was successfully created.
    #   Resolver is logging queries that originate in the specified VPC.
    # - `DELETING`: Resolver is deleting this query logging configuration.
    # - `FAILED`: Resolver can't deliver logs to the location that is
    #   specified in the query logging configuration. Here are two common
    #   causes: The specified destination (for example, an Amazon S3 bucket)
    #   was deleted.
    # - Permissions don't allow sending logs to the destination.
    member status : (AWS::Route53Resolver::ResolverQueryLogConfigStatus | ::String), "Status", converter: AWS::Route53Resolver::Converters::ResolverQueryLogConfigStatus

    # An indication of whether the query logging configuration is shared
    # with other Amazon Web Services accounts, or was shared with the
    # current account by another 			Amazon Web Services account. Sharing is
    # configured through Resource Access Manager (RAM).
    member share_status : (AWS::Route53Resolver::ShareStatus | ::String), "ShareStatus", converter: AWS::Route53Resolver::Converters::ShareStatus

    # The number of VPCs that are associated with the query logging
    # configuration.
    member association_count : ::Int32, "AssociationCount", default: 0

    # The ARN for the query logging configuration.
    member arn : ::String, "Arn"

    # The name of the query logging configuration.
    member name : ::String, "Name"

    # The ARN of the resource that you want Resolver to send query logs: an
    # Amazon S3 bucket, a CloudWatch Logs log group, or 			a Kinesis Data
    # Firehose delivery stream.
    member destination_arn : ::String, "DestinationArn"

    # A unique string that identifies the request that created the query
    # logging configuration. 			The `CreatorRequestId` allows failed
    # requests to be retried without the risk 			of running the operation
    # twice.
    member creator_request_id : ::String, "CreatorRequestId"

    # The date and time that the query logging configuration was created, in
    # Unix time format and Coordinated Universal Time (UTC).
    member creation_time : ::String, "CreationTime"

    define_shape_methods
  end

  # In the response to an
  # 			[AssociateResolverQueryLogConfig](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_AssociateResolverQueryLogConfig.html),
  # 			[DisassociateResolverQueryLogConfig](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_DisassociateResolverQueryLogConfig.html),
  # 			[GetResolverQueryLogConfigAssociation](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_GetResolverQueryLogConfigAssociation.html),
  # 			or
  # 			[ListResolverQueryLogConfigAssociations](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ListResolverQueryLogConfigAssociations.html),
  # 			request, a complex type that contains settings for a specified
  # association between an Amazon VPC and a query logging configuration.
  class ResolverQueryLogConfigAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the query logging association.
    member id : ::String, "Id"

    # The ID of the query logging configuration that a VPC is associated
    # with.
    member resolver_query_log_config_id : ::String, "ResolverQueryLogConfigId"

    # The ID of the Amazon VPC that is associated with the query logging
    # configuration.
    member resource_id : ::String, "ResourceId"

    # The status of the specified query logging association. Valid values
    # include the following:
    #
    # - `CREATING`: Resolver is creating an association between an Amazon
    #   VPC and a query logging configuration.
    # - `ACTIVE`: The association between an Amazon VPC and a query logging
    #   configuration was successfully created. Resolver is logging queries
    #   that originate in the specified VPC.
    # - `DELETING`: Resolver is deleting this query logging association.
    # - `FAILED`: Resolver either couldn't create or couldn't delete the
    #   query logging association.
    member status : (AWS::Route53Resolver::ResolverQueryLogConfigAssociationStatus | ::String), "Status", converter: AWS::Route53Resolver::Converters::ResolverQueryLogConfigAssociationStatus

    # If the value of `Status` is `FAILED`, the value of `Error` indicates
    # the cause:
    #
    # - `DESTINATION_NOT_FOUND`: The specified destination (for example, an
    #   Amazon S3 bucket) was deleted.
    # - `ACCESS_DENIED`: Permissions don't allow sending logs to the
    #   destination.
    #
    # If the value of `Status` is a value other than `FAILED`, `Error` is
    # null.
    member error : (AWS::Route53Resolver::ResolverQueryLogConfigAssociationError | ::String), "Error", converter: AWS::Route53Resolver::Converters::ResolverQueryLogConfigAssociationError

    # Contains additional information about the error. If the value or
    # `Error` is null, the value of `ErrorMessage` also is null.
    member error_message : ::String, "ErrorMessage"

    # The date and time that the VPC was associated with the query logging
    # configuration, in Unix time format and Coordinated Universal Time
    # (UTC).
    member creation_time : ::String, "CreationTime"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::ResolverQueryLogConfigAssociationError, ResolverQueryLogConfigAssociationError,
    {None, "NONE", ""},
    {DestinationNotFound, "DESTINATION_NOT_FOUND", ""},
    {AccessDenied, "ACCESS_DENIED", ""},
    {InternalServiceError, "INTERNAL_SERVICE_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::ResolverQueryLogConfigAssociationStatus, ResolverQueryLogConfigAssociationStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {ActionNeeded, "ACTION_NEEDED", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::ResolverQueryLogConfigStatus, ResolverQueryLogConfigStatus,
    {Creating, "CREATING", ""},
    {Created, "CREATED", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  # For queries that originate in your VPC, detailed information about a
  # Resolver rule, which specifies how to route DNS queries 			out of the
  # VPC. The `ResolverRule` parameter appears in the response to a
  # 			[CreateResolverRule](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_CreateResolverRule.html),
  # 			[DeleteResolverRule](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_DeleteResolverRule.html),
  # 			[GetResolverRule](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_GetResolverRule.html),
  # 			[ListResolverRules](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ListResolverRules.html),
  # 			or
  # 			[UpdateResolverRule](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_UpdateResolverRule.html)
  # request.
  class ResolverRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID that Resolver assigned to the Resolver rule when you created
    # it.
    member id : ::String, "Id"

    # A unique string that you specified when you created the Resolver rule.
    # 				`CreatorRequestId` identifies the request and allows failed
    # requests to 			be retried without the risk of running the operation
    # twice.
    member creator_request_id : ::String, "CreatorRequestId"

    # The ARN (Amazon Resource Name) for the Resolver rule specified by
    # `Id`.
    member arn : ::String, "Arn"

    # DNS queries for this domain name are forwarded to the IP addresses
    # that are specified in `TargetIps`. If a query matches 			multiple
    # Resolver rules (example.com and www.example.com), the query is routed
    # using the Resolver rule that contains the most specific domain name
    # 			(www.example.com).
    member domain_name : ::String, "DomainName"

    # A code that specifies the current status of the Resolver rule.
    member status : (AWS::Route53Resolver::ResolverRuleStatus | ::String), "Status", converter: AWS::Route53Resolver::Converters::ResolverRuleStatus

    # A detailed description of the status of a Resolver rule.
    member status_message : ::String, "StatusMessage"

    # When you want to forward DNS queries for specified domain name to
    # resolvers on your network, specify `FORWARD` or `DELEGATE`. 			If a
    # query matches multiple Resolver rules (example.com and
    # www.example.com), outbound DNS queries are routed using the Resolver
    # rule that contains 			the most specific domain name (www.example.com).
    #
    # When you have a forwarding rule to forward DNS queries for a domain to
    # your network and you want Resolver to process queries for 			a
    # subdomain of that domain, specify `SYSTEM`.
    #
    # For example, to forward DNS queries for example.com to resolvers on
    # your network, you create a rule and specify `FORWARD` 			for
    # `RuleType`. To then have Resolver process queries for
    # apex.example.com, you create a rule and specify 			`SYSTEM` for
    # `RuleType`.
    #
    # Currently, only Resolver can create rules that have a value of
    # `RECURSIVE` for `RuleType`.
    member rule_type : (AWS::Route53Resolver::RuleTypeOption | ::String), "RuleType", converter: AWS::Route53Resolver::Converters::RuleTypeOption

    # The name for the Resolver rule, which you specified when you created
    # the Resolver rule.
    #
    # The name can be up to 64 characters long and can contain letters (a-z,
    # A-Z), numbers (0-9), hyphens (-), underscores (_), and spaces. The
    # name cannot consist of only numbers.
    member name : ::String, "Name"

    # An array that contains the IP addresses and ports that an outbound
    # endpoint forwards DNS queries to. Typically, 			these are the IP
    # addresses of DNS resolvers on your network.
    member target_ips : ::Array(AWS::Route53Resolver::TargetAddress), "TargetIps"

    # The ID of the endpoint that the rule is associated with.
    member resolver_endpoint_id : ::String, "ResolverEndpointId"

    # When a rule is shared with another Amazon Web Services account, the
    # account ID of the account that the rule is shared with.
    member owner_id : ::String, "OwnerId"

    # Whether the rule is shared and, if so, whether the current account is
    # sharing the rule with 			another account, or another account is
    # sharing the rule with the current account.
    member share_status : (AWS::Route53Resolver::ShareStatus | ::String), "ShareStatus", converter: AWS::Route53Resolver::Converters::ShareStatus

    # The date and time that the Resolver rule was created, in Unix time
    # format and Coordinated Universal Time (UTC).
    member creation_time : ::String, "CreationTime"

    # The date and time that the Resolver rule was last updated, in Unix
    # time format and Coordinated Universal Time (UTC).
    member modification_time : ::String, "ModificationTime"

    # DNS queries with delegation records that point to this domain name are
    # forwarded to resolvers on your network.
    member delegation_record : ::String, "DelegationRecord"

    define_shape_methods
  end

  # In the response to an
  # 			[AssociateResolverRule](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_AssociateResolverRule.html),
  # 			[DisassociateResolverRule](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_DisassociateResolverRule.html),
  # 			or
  # 			[ListResolverRuleAssociations](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ListResolverRuleAssociations.html)
  # 			request, provides information about an association between a Resolver
  # rule and a VPC. 			The association determines which DNS queries that
  # originate in the VPC are forwarded to your network.
  class ResolverRuleAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the association between a Resolver rule and a VPC. Resolver
    # assigns this value when you submit an
    # 			[AssociateResolverRule](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_AssociateResolverRule.html)
    # 			request.
    member id : ::String, "Id"

    # The ID of the Resolver rule that you associated with the VPC that is
    # specified by `VPCId`.
    member resolver_rule_id : ::String, "ResolverRuleId"

    # The name of an association between a Resolver rule and a VPC.
    #
    # The name can be up to 64 characters long and can contain letters (a-z,
    # A-Z), numbers (0-9), hyphens (-), underscores (_), and spaces. The
    # name cannot consist of only numbers.
    member name : ::String, "Name"

    # The ID of the VPC that you associated the Resolver rule with.
    member vpc_id : ::String, "VPCId"

    # A code that specifies the current status of the association between a
    # Resolver rule and a VPC.
    member status : (AWS::Route53Resolver::ResolverRuleAssociationStatus | ::String), "Status", converter: AWS::Route53Resolver::Converters::ResolverRuleAssociationStatus

    # A detailed description of the status of the association between a
    # Resolver rule and a VPC.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::ResolverRuleAssociationStatus, ResolverRuleAssociationStatus,
    {Creating, "CREATING", ""},
    {Complete, "COMPLETE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
    {Overridden, "OVERRIDDEN", ""},
  )

  # In an
  # 			[UpdateResolverRule](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_UpdateResolverRule.html)
  # 			request, information about the changes that you want to make.
  class ResolverRuleConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The new name for the Resolver rule. The name that you specify appears
    # in the Resolver dashboard in the Route 53 console.
    #
    # The name can be up to 64 characters long and can contain letters (a-z,
    # A-Z), numbers (0-9), hyphens (-), underscores (_), and spaces. The
    # name cannot consist of only numbers.
    member name : ::String, "Name"

    # For DNS queries that originate in your VPC, the new IP addresses that
    # you want to route outbound DNS queries to.
    member target_ips : ::Array(AWS::Route53Resolver::TargetAddress), "TargetIps"

    # The ID of the new outbound Resolver endpoint that you want to use to
    # route DNS queries to the IP addresses that you specify in
    # 			`TargetIps`.
    member resolver_endpoint_id : ::String, "ResolverEndpointId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::ResolverRuleStatus, ResolverRuleStatus,
    {Complete, "COMPLETE", ""},
    {Deleting, "DELETING", ""},
    {Updating, "UPDATING", ""},
    {Failed, "FAILED", ""},
  )

  struct ResourceExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # For a `ResourceExistsException` error, the type of resource that the
    # error applies to.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The resource that you tried to create already exists.
  class ResourceExistsException < ServiceError
    json_error ResourceExistsExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # For a `ResourceInUseException` error, the type of resource that is
    # currently in use.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The resource that you tried to update or delete is currently in use.
  class ResourceInUseException < ServiceError
    json_error ResourceInUseExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # For a `ResourceNotFoundException` error, the type of resource that
    # doesn't exist.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The specified resource doesn't exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # For a `ResourceUnavailableException` error, the type of resource that
    # isn't available.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The specified resource isn't available.
  class ResourceUnavailableException < ServiceError
    json_error ResourceUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::RuleTypeOption, RuleTypeOption,
    {Forward, "FORWARD", ""},
    {System, "SYSTEM", ""},
    {Recursive, "RECURSIVE", ""},
    {Delegate, "DELEGATE", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Fulfilling the request would cause one or more quotas to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::ShareStatus, ShareStatus,
    {NotShared, "NOT_SHARED", ""},
    {SharedWithMe, "SHARED_WITH_ME", ""},
    {SharedByMe, "SHARED_BY_ME", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::SortOrder, SortOrder,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  # Identifies the Amazon Web Services Marketplace product that backs a
  # partner-managed rule type. Returned as part of
  # FirewallRuleTypeDefinition when the rule type variant requires an active
  # customer subscription to the named product.
  class SubscriptionInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon Web Services Marketplace seller (vendor) that
    # publishes the partner threat-protection product (for example, `Palo
    # Alto Networks`).
    member vendor_name : ::String, "VendorName"

    # The Amazon Web Services Marketplace product identifier of the partner
    # threat-protection product. Use this value to verify or manage the
    # calling account's subscription in Amazon Web Services Marketplace.
    member product_id : ::String, "ProductId"

    define_shape_methods
  end

  # One tag that you want to add to the specified resource. A tag consists
  # of a `Key` (a name for the tag) and a `Value`.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the tag. For example, if you want to associate Resolver
    # resources with the account IDs of your customers for billing purposes,
    # 			the value of `Key` might be `account-id`.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value for the tag. For example, if `Key` is `account-id`, then
    # `Value` might be the ID of the 			customer account that you're
    # creating the resource for.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the resource that you want to add
    # tags to. To get the ARN for a resource, use the applicable 			`Get` or
    # `List` command:
    #
    # - [GetResolverEndpoint](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_GetResolverEndpoint.html)
    # - [GetResolverRule](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_GetResolverRule.html)
    # - [GetResolverRuleAssociation](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_GetResolverRuleAssociation.html)
    # - [ListResolverEndpoints](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ListResolverEndpoints.html)
    # - [ListResolverRuleAssociations](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ListResolverRuleAssociations.html)
    # - [ListResolverRules](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ListResolverRules.html)
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The tags that you want to add to the specified resource.
    member tags : ::Array(AWS::Route53Resolver::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # In a
  # 			[CreateResolverRule](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_CreateResolverRule.html)
  # 			request, an array of the IPs that you want to forward DNS queries to.
  class TargetAddress
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One IPv4 address that you want to forward DNS queries to.
    member ip : ::String, "Ip"

    # The port at `Ip` that you want to forward DNS queries to.
    member port : ::Int32, "Port"

    # One IPv6 address that you want to forward DNS queries to.
    member ipv6 : ::String, "Ipv6"

    # The protocols for the target address. The protocol you choose needs to
    # be supported by the outbound endpoint of the Resolver rule.
    member protocol : (AWS::Route53Resolver::Protocol | ::String), "Protocol", converter: AWS::Route53Resolver::Converters::Protocol

    # The Server Name Indication of the DoH server that you want to forward
    # queries to. 			This is only used if the Protocol of the
    # `TargetAddress` is `DoH`.
    member server_name_indication : ::String, "ServerNameIndication"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was throttled. Try again in a few minutes.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  struct UnknownResourceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource doesn't exist.
  class UnknownResourceException < ServiceError
    json_error UnknownResourceExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the resource that you want to
    # remove tags from. To get the ARN for a resource, use the applicable
    # 			`Get` or `List` command:
    #
    # - [GetResolverEndpoint](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_GetResolverEndpoint.html)
    # - [GetResolverRule](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_GetResolverRule.html)
    # - [GetResolverRuleAssociation](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_GetResolverRuleAssociation.html)
    # - [ListResolverEndpoints](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ListResolverEndpoints.html)
    # - [ListResolverRuleAssociations](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ListResolverRuleAssociations.html)
    # - [ListResolverRules](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_ListResolverRules.html)
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The tags that you want to remove to the specified resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateFirewallConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the VPC that the configuration is for.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # Determines how Route 53 Resolver handles queries during failures, for
    # example when all traffic that is sent to DNS Firewall fails to receive
    # a reply.
    #
    # - By default, fail open is disabled, which means the failure mode is
    #   closed. This approach favors security over availability. DNS
    #   Firewall blocks queries that it is unable to evaluate properly.
    # - If you enable this option, the failure mode is open. This approach
    #   favors availability over security. DNS Firewall allows queries to
    #   proceed if it is unable to properly evaluate them.
    #
    # This behavior is only enforced for VPCs that have at least one DNS
    # Firewall rule group association.
    member firewall_fail_open : (AWS::Route53Resolver::FirewallFailOpenStatus | ::String), "FirewallFailOpen", converter: AWS::Route53Resolver::Converters::FirewallFailOpenStatus, required: true

    define_shape_methods
  end

  class UpdateFirewallConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Configuration of the firewall behavior provided by DNS Firewall for a
    # single VPC.
    member firewall_config : AWS::Route53Resolver::FirewallConfig, "FirewallConfig"

    define_shape_methods
  end

  class UpdateFirewallDomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the domain list whose domains you want to update.
    member firewall_domain_list_id : ::String, "FirewallDomainListId", required: true

    # **Required.**
    # What you want DNS Firewall to do with the domains that you are
    # providing:
    #
    # - `ADD` - Add the domains to the ones that are already in the domain
    #   list. For an AutoAllowlist rule's managed domain list, this also
    #   marks the observed domains as allowed.
    # - `REMOVE` - Search the domain list for the domains and remove them
    #   from the list. For an AutoAllowlist rule's managed domain list, the
    #   rule no longer allows the removed domains, unless a wildcard entry
    #   that's still on the list matches them.
    # - `REPLACE` - Update the domain list to exactly match the list that
    #   you are providing. Not supported for an AutoAllowlist rule's managed
    #   domain list.
    # - `DENY` - For an AutoAllowlist rule's managed domain list only, mark
    #   the specified observed domains as denied so that they're no longer
    #   listed for review. If a domain is on the managed domain list, `DENY`
    #   also removes it from the list. Specify fully qualified domain names.
    #   Wildcards aren't accepted.
    member operation : (AWS::Route53Resolver::FirewallDomainUpdateOperation | ::String), "Operation", converter: AWS::Route53Resolver::Converters::FirewallDomainUpdateOperation, required: true

    # **Required.**
    # A list of domains to use in the update operation.
    #
    # **Important:**
    #
    # There is a limit of 1000 domains per request.
    #
    # Each domain specification in your domain list must satisfy the
    # following 	requirements:
    #
    # - It can optionally start with `*` (asterisk).
    # - With the exception of the optional starting asterisk, it must only
    #   contain the following characters: `A-Z`, `a-z`, `0-9`, `-` (hyphen).
    # - It must be from 1-255 characters in length.
    member domains : ::Array(::String), "Domains", required: true

    define_shape_methods
  end

  class UpdateFirewallDomainsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the firewall domain list that DNS Firewall just updated.
    member id : ::String, "Id"

    # The name of the domain list.
    member name : ::String, "Name"

    # Status of the `UpdateFirewallDomains` request.
    member status : (AWS::Route53Resolver::FirewallDomainListStatus | ::String), "Status", converter: AWS::Route53Resolver::Converters::FirewallDomainListStatus

    # Additional information about the status of the list, if available.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  # The details for updating a single firewall rule in a batch operation.
  class UpdateFirewallRuleEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the firewall rule group for the rule.
    member firewall_rule_group_id : ::String, "FirewallRuleGroupId", required: true

    # The ID of the domain list to use in the rule. This setting is mutually
    # exclusive with `DnsThreatProtection` and `FirewallRuleType`.
    member firewall_domain_list_id : ::String, "FirewallDomainListId"

    # The ID of the DNS Firewall Advanced rule.
    member firewall_threat_protection_id : ::String, "FirewallThreatProtectionId"

    # The setting that determines the processing order of the rule in the
    # rule group. DNS Firewall processes the rules in a rule group by order
    # of priority, starting from the lowest setting.
    member priority : ::Int32, "Priority"

    # The action that DNS Firewall should take on a DNS query when it
    # matches one of the domains in the rule's domain list, or a threat in a
    # DNS Firewall Advanced rule:
    #
    # - `ALLOW` - Permit the request to go through. Not available for DNS
    #   Firewall Advanced rules.
    # - `ALERT` - Permit the request and send metrics and logs to
    #   CloudWatch.
    # - `BLOCK` - Disallow the request. This option requires additional
    #   details in the rule's `BlockResponse`.
    member action : (AWS::Route53Resolver::Action | ::String), "Action", converter: AWS::Route53Resolver::Converters::Action

    # The way that you want DNS Firewall to block the request, used with the
    # rule action setting `BLOCK`.
    #
    # - `NODATA` - Respond indicating that the query was successful, but no
    #   response is available for it.
    # - `NXDOMAIN` - Respond indicating that the domain name that's in the
    #   query doesn't exist.
    # - `OVERRIDE` - Provide a custom override in the response. This option
    #   requires custom handling details in the rule's `BlockOverride*`
    #   settings.
    member block_response : (AWS::Route53Resolver::BlockResponse | ::String), "BlockResponse", converter: AWS::Route53Resolver::Converters::BlockResponse

    # The custom DNS record to send back in response to the query. Used for
    # the rule action `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    member block_override_domain : ::String, "BlockOverrideDomain"

    # The DNS record's type. This determines the format of the record value
    # that you provided in `BlockOverrideDomain`. Used for the rule action
    # `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    member block_override_dns_type : (AWS::Route53Resolver::BlockOverrideDnsType | ::String), "BlockOverrideDnsType", converter: AWS::Route53Resolver::Converters::BlockOverrideDnsType

    # The recommended amount of time, in seconds, for the DNS resolver or
    # web browser to cache the provided override record. Used for the rule
    # action `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    #
    # This setting is required if the `BlockResponse` setting is `OVERRIDE`.
    member block_override_ttl : ::Int32, "BlockOverrideTtl"

    # The name of the rule.
    member name : ::String, "Name"

    # How you want the rule to evaluate DNS redirection in the DNS
    # redirection chain, such as CNAME or DNAME.
    #
    # `INSPECT_REDIRECTION_DOMAIN`: (Default) inspects all domains in the
    # redirection chain. The individual domains in the redirection chain
    # must be added to the domain list.
    #
    # `TRUST_REDIRECTION_DOMAIN`: Inspects only the first domain in the
    # redirection chain. You don't need to add the subsequent domains in the
    # redirection list to the domain list.
    #
    # You can't set this value on an AutoAllowlist rule, which always
    # inspects the redirection chain.
    member firewall_domain_redirection_action : (AWS::Route53Resolver::FirewallDomainRedirectionAction | ::String), "FirewallDomainRedirectionAction", converter: AWS::Route53Resolver::Converters::FirewallDomainRedirectionAction

    # The DNS query type you want the rule to evaluate. Allowed values are:
    #
    # - A: Returns an IPv4 address.
    # - AAAA: Returns an IPv6 address.
    # - CAA: Restricts CAs that can create SSL/TLS certifications for the
    #   domain.
    # - CNAME: Returns another domain name.
    # - DS: Record that identifies the DNSSEC signing key of a delegated
    #   zone.
    # - MX: Specifies mail servers.
    # - NAPTR: Regular-expression-based rewriting of domain names.
    # - NS: Authoritative name servers.
    # - PTR: Maps an IP address to a domain name.
    # - SOA: Start of authority record for the zone.
    # - SPF: Lists the servers authorized to send emails from a domain.
    # - SRV: Application specific values that identify servers.
    # - TXT: Verifies email senders and application-specific values.
    # - A query type you define by using the DNS type ID, for example 28 for
    #   AAAA. The values must be defined as TYPENUMBER, where the NUMBER can
    #   be 1-65534, for example, TYPE28. For more information, see [List of
    #   DNS record
    #   types](https://en.wikipedia.org/wiki/List_of_DNS_record_types).
    #
    # You can't set `Qtype` on an AutoAllowlist rule, because the rule
    # applies to all query types.
    member qtype : ::String, "Qtype"

    # The type of the DNS Firewall Advanced rule. This setting is mutually
    # exclusive with `FirewallDomainListId` and `FirewallRuleType`. Valid
    # values are:
    #
    # - `DGA`: Domain generation algorithms detection. DGAs are used by
    #   attackers to generate a large number of domains to launch malware
    #   attacks.
    # - `DNS_TUNNELING`: DNS tunneling detection. DNS tunneling is used by
    #   attackers to exfiltrate data from the client by using the DNS tunnel
    #   without making a network connection to the client.
    # - `DICTIONARY_DGA`: Dictionary-based domain generation algorithms
    #   detection. Dictionary DGAs use wordlists to generate domains that
    #   appear more legitimate, making them harder to detect than
    #   traditional DGAs.
    member dns_threat_protection : (AWS::Route53Resolver::DnsThreatProtection | ::String), "DnsThreatProtection", converter: AWS::Route53Resolver::Converters::DnsThreatProtection

    # The confidence threshold for DNS Firewall Advanced. You must provide
    # this value when you create or update a DNS Firewall Advanced rule. The
    # confidence level values mean:
    #
    # - `LOW`: Provides the highest detection rate for threats, but also
    #   increases false positives.
    # - `MEDIUM`: Provides a balance between detecting threats and false
    #   positives.
    # - `HIGH`: Detects only the most well corroborated threats with a low
    #   rate of false positives.
    member confidence_threshold : (AWS::Route53Resolver::ConfidenceThreshold | ::String), "ConfidenceThreshold", converter: AWS::Route53Resolver::Converters::ConfidenceThreshold

    # The rule type configuration for the firewall rule. This is a tagged
    # union — set exactly one of its members. This setting is mutually
    # exclusive with the top-level `FirewallDomainListId` and
    # `DnsThreatProtection` fields. Use one of:
    #
    # - `FirewallAdvancedContentCategory` — match an Amazon Web
    #   Services-managed content category (for example,
    #   `VIOLENCE_AND_HATE_SPEECH`).
    # - `FirewallAdvancedThreatCategory` — match an Amazon Web
    #   Services-managed advanced threat category (for example, `PHISHING`).
    # - `DnsThreatProtection` — match a built-in DNS Firewall Advanced
    #   threat detector (`DGA`, `DNS_TUNNELING`, or `DICTIONARY_DGA`).
    # - `PartnerThreatProtection` — match a third-party threat feed
    #   delivered through Amazon Web Services Marketplace. The selected
    #   partner must be an active subscription on the calling account.
    #
    # To enumerate the values supported in your account, call
    # ListFirewallRuleTypes.
    #
    # You can't specify `FirewallRuleType` when you update an AutoAllowlist
    # rule, even with its current values. `InitialDataTimeframeHours` and
    # `ImportFromFirewallDomainListId` can't be changed. To change them,
    # delete the rule and create a new one. Deleting an AutoAllowlist rule
    # also deletes its managed domain list and the domains that you allowed.
    member firewall_rule_type : AWS::Route53Resolver::FirewallRuleType, "FirewallRuleType"

    define_shape_methods
  end

  class UpdateFirewallRuleGroupAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the FirewallRuleGroupAssociation.
    member firewall_rule_group_association_id : ::String, "FirewallRuleGroupAssociationId", required: true

    # The setting that determines the processing order of the rule group
    # among the rule 			groups that you associate with the specified VPC.
    # DNS Firewall filters VPC traffic 			starting from the rule group with
    # the lowest numeric priority setting.
    #
    # You must specify a unique priority for each rule group that you
    # associate with a single VPC. To make it easier to insert rule groups
    # later, leave space between the numbers, for example, use 100, 200, and
    # so on. You can change the priority setting for a rule group
    # association after you create it.
    member priority : ::Int32, "Priority"

    # If enabled, this setting disallows modification or removal of the
    # association, to help prevent against accidentally altering DNS
    # firewall protections.
    member mutation_protection : (AWS::Route53Resolver::MutationProtectionStatus | ::String), "MutationProtection", converter: AWS::Route53Resolver::Converters::MutationProtectionStatus

    # The name of the rule group association.
    member name : ::String, "Name"

    define_shape_methods
  end

  class UpdateFirewallRuleGroupAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The association that you just updated.
    member firewall_rule_group_association : AWS::Route53Resolver::FirewallRuleGroupAssociation, "FirewallRuleGroupAssociation"

    define_shape_methods
  end

  class UpdateFirewallRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the firewall rule group for the rule.
    member firewall_rule_group_id : ::String, "FirewallRuleGroupId", required: true

    # The ID of the domain list to use in the rule.
    member firewall_domain_list_id : ::String, "FirewallDomainListId"

    # The DNS Firewall Advanced rule ID.
    member firewall_threat_protection_id : ::String, "FirewallThreatProtectionId"

    # The setting that determines the processing order of the rule in the
    # rule group. DNS Firewall processes the rules in a rule group by order
    # of priority, starting from the lowest setting.
    #
    # You must specify a unique priority for each rule in a rule group. To
    # make it easier to insert rules later, leave space between the numbers,
    # for example, use 100, 200, and so on. You can change the priority
    # setting for the rules in a rule group at any time.
    member priority : ::Int32, "Priority"

    # The action that DNS Firewall should take on a DNS query when it
    # matches one of the domains in the rule's domain list, or a threat in a
    # DNS Firewall Advanced rule:
    #
    # - `ALLOW` - Permit the request to go through. Not available for DNS
    #   Firewall Advanced rules.
    # - `ALERT` - Permit the request to go through but send an alert to the
    #   logs.
    # - `BLOCK` - Disallow the request. This option requires additional
    #   details in the rule's `BlockResponse`.
    member action : (AWS::Route53Resolver::Action | ::String), "Action", converter: AWS::Route53Resolver::Converters::Action

    # The way that you want DNS Firewall to block the request. Used for the
    # rule action setting `BLOCK`.
    #
    # - `NODATA` - Respond indicating that the query was successful, but no
    #   response is available for it.
    # - `NXDOMAIN` - Respond indicating that the domain name that's in the
    #   query doesn't exist.
    # - `OVERRIDE` - Provide a custom override in the response. This option
    #   requires custom handling details in the rule's `BlockOverride*`
    #   settings.
    member block_response : (AWS::Route53Resolver::BlockResponse | ::String), "BlockResponse", converter: AWS::Route53Resolver::Converters::BlockResponse

    # The custom DNS record to send back in response to the query. Used for
    # the rule action `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    member block_override_domain : ::String, "BlockOverrideDomain"

    # The DNS record's type. This determines the format of the record value
    # that you provided in `BlockOverrideDomain`. Used for the rule action
    # `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    member block_override_dns_type : (AWS::Route53Resolver::BlockOverrideDnsType | ::String), "BlockOverrideDnsType", converter: AWS::Route53Resolver::Converters::BlockOverrideDnsType

    # The recommended amount of time, in seconds, for the DNS resolver or
    # web browser to cache the provided override record. Used for the rule
    # action `BLOCK` with a `BlockResponse` setting of `OVERRIDE`.
    member block_override_ttl : ::Int32, "BlockOverrideTtl"

    # The name of the rule.
    member name : ::String, "Name"

    # How you want the the rule to evaluate DNS redirection in the DNS
    # redirection chain, such as CNAME or DNAME.
    #
    # `INSPECT_REDIRECTION_DOMAIN`: (Default) inspects all domains in the
    # redirection chain. The individual domains in the redirection chain
    # must be 			added to the domain list.
    #
    # `TRUST_REDIRECTION_DOMAIN`: Inspects only the first domain in the
    # redirection chain. You don't need to add the subsequent domains in the
    # domain in the redirection list to 			the domain list.
    #
    # You can't set this value on an AutoAllowlist rule, which always
    # inspects the redirection chain.
    member firewall_domain_redirection_action : (AWS::Route53Resolver::FirewallDomainRedirectionAction | ::String), "FirewallDomainRedirectionAction", converter: AWS::Route53Resolver::Converters::FirewallDomainRedirectionAction

    # The DNS query type you want the rule to evaluate. Allowed values are;
    #
    # - A: Returns an IPv4 address.
    # - AAAA: Returns an Ipv6 address.
    # - CAA: Restricts CAs that can create SSL/TLS certifications for the
    #   domain.
    # - CNAME: Returns another domain name.
    # - DS: Record that identifies the DNSSEC signing key of a delegated
    #   zone.
    # - MX: Specifies mail servers.
    # - NAPTR: Regular-expression-based rewriting of domain names.
    # - NS: Authoritative name servers.
    # - PTR: Maps an IP address to a domain name.
    # - SOA: Start of authority record for the zone.
    # - SPF: Lists the servers authorized to send emails from a domain.
    # - SRV: Application specific values that identify servers.
    # - TXT: Verifies email senders and application-specific values.
    # - A query type you define by using the DNS type ID, for example 28 for
    #   AAAA. The values must be defined as TYPENUMBER, where the NUMBER can
    #   be 1-65534, for example, TYPE28. For more information, see [List of
    #   DNS record
    #   types](https://en.wikipedia.org/wiki/List_of_DNS_record_types). If
    #   you set up a firewall BLOCK rule with action NXDOMAIN on query type
    #   equals AAAA, this action will not be applied to synthetic IPv6
    #   addresses generated when DNS64 is enabled.
    #
    # You can't set `Qtype` on an AutoAllowlist rule, because the rule
    # applies to all query types.
    member qtype : ::String, "Qtype"

    # The type of the DNS Firewall Advanced rule. This setting is mutually
    # exclusive with `FirewallDomainListId` and `FirewallRuleType`. Valid
    # values are:
    #
    # - `DGA`: Domain generation algorithms detection. DGAs are used by
    #   attackers to generate a large number of domains to launch malware
    #   attacks.
    # - `DNS_TUNNELING`: DNS tunneling detection. DNS tunneling is used by
    #   attackers to exfiltrate data from the client by using the DNS tunnel
    #   without making a network connection to the client.
    # - `DICTIONARY_DGA`: Dictionary-based domain generation algorithms
    #   detection. Dictionary DGAs use wordlists to generate domains that
    #   appear more legitimate, making them harder to detect than
    #   traditional DGAs.
    member dns_threat_protection : (AWS::Route53Resolver::DnsThreatProtection | ::String), "DnsThreatProtection", converter: AWS::Route53Resolver::Converters::DnsThreatProtection

    # The confidence threshold for DNS Firewall Advanced. You must provide
    # this value when you create a DNS Firewall Advanced rule. The
    # confidence 			level values mean:
    #
    # - `LOW`: Provides the highest detection rate for threats, but also
    #   increases false positives.
    # - `MEDIUM`: Provides a balance between detecting threats and false
    #   positives.
    # - `HIGH`: Detects only the most well corroborated threats with a low
    #   rate of false positives.
    member confidence_threshold : (AWS::Route53Resolver::ConfidenceThreshold | ::String), "ConfidenceThreshold", converter: AWS::Route53Resolver::Converters::ConfidenceThreshold

    # The rule type configuration for the firewall rule. This is a tagged
    # union — set exactly one of its members. This setting is mutually
    # exclusive with the top-level `FirewallDomainListId` and
    # `DnsThreatProtection` fields. Use one of:
    #
    # - `FirewallAdvancedContentCategory` — match an Amazon Web
    #   Services-managed content category (for example,
    #   `VIOLENCE_AND_HATE_SPEECH`).
    # - `FirewallAdvancedThreatCategory` — match an Amazon Web
    #   Services-managed advanced threat category (for example, `PHISHING`).
    # - `DnsThreatProtection` — match a built-in DNS Firewall Advanced
    #   threat detector (`DGA`, `DNS_TUNNELING`, or `DICTIONARY_DGA`).
    # - `PartnerThreatProtection` — match a third-party threat feed
    #   delivered through Amazon Web Services Marketplace. The selected
    #   partner must be an active subscription on the calling account.
    #
    # To enumerate the values supported in your account, call
    # ListFirewallRuleTypes.
    #
    # You can't specify `FirewallRuleType` when you update an AutoAllowlist
    # rule, even with its current values. `InitialDataTimeframeHours` and
    # `ImportFromFirewallDomainListId` can't be changed. To change them,
    # delete the rule and create a new one. Deleting an AutoAllowlist rule
    # also deletes its managed domain list and the domains that you allowed.
    member firewall_rule_type : AWS::Route53Resolver::FirewallRuleType, "FirewallRuleType"

    define_shape_methods
  end

  class UpdateFirewallRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The firewall rule that you just updated.
    member firewall_rule : AWS::Route53Resolver::FirewallRule, "FirewallRule"

    define_shape_methods
  end

  # Provides information about the IP address type in response to
  # [UpdateResolverEndpoint](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53resolver_UpdateResolverEndpoint.html).
  class UpdateIpAddress
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the IP address, specified by the `ResolverEndpointId`.
    member ip_id : ::String, "IpId", required: true

    # **Required.**
    # The IPv6 address that you want to use for DNS queries.
    member ipv6 : ::String, "Ipv6", required: true

    define_shape_methods
  end

  class UpdateOutpostResolverRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique string that identifies Resolver on an Outpost.
    member id : ::String, "Id", required: true

    # Name of the Resolver on the Outpost.
    member name : ::String, "Name"

    # The Amazon EC2 instance count for a Resolver on the Outpost.
    member instance_count : ::Int32, "InstanceCount"

    # Amazon EC2 instance type.
    member preferred_instance_type : ::String, "PreferredInstanceType"

    define_shape_methods
  end

  class UpdateOutpostResolverResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response to an `UpdateOutpostResolver` request.
    member outpost_resolver : AWS::Route53Resolver::OutpostResolver, "OutpostResolver"

    define_shape_methods
  end

  class UpdateResolverConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Amazon Virtual Private Cloud VPC or a Route 53 Profile
    # that you're configuring Resolver for.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # Indicates whether or not the Resolver will create autodefined rules
    # for reverse DNS 			lookups. This is enabled by default. Disabling this
    # option will also affect EC2-Classic 			instances using ClassicLink.
    # For more information, see
    # [ClassicLink](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/vpc-classiclink.html)
    # in the 					*Amazon EC2 guide*.
    #
    # **Important:**
    #
    # We are retiring EC2-Classic on August 15, 2022. We recommend that you
    # migrate from EC2-Classic to a VPC. For more information, see [Migrate
    # from EC2-Classic to a
    # VPC](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/vpc-migrate.html)
    # in the 			*Amazon EC2 guide* and the blog [EC2-Classic Networking is
    # Retiring – Here’s How to
    # Prepare](http://aws.amazon.com/blogs/aws/ec2-classic-is-retiring-heres-how-to-prepare/).
    #
    # **Note:**
    #
    # It can take some time for the status change to be completed.
    member autodefined_reverse_flag : (AWS::Route53Resolver::AutodefinedReverseFlag | ::String), "AutodefinedReverseFlag", converter: AWS::Route53Resolver::Converters::AutodefinedReverseFlag, required: true

    define_shape_methods
  end

  class UpdateResolverConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array that contains settings for the specified Resolver
    # configuration.
    member resolver_config : AWS::Route53Resolver::ResolverConfig, "ResolverConfig"

    define_shape_methods
  end

  class UpdateResolverDnssecConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the virtual private cloud (VPC) that you're updating the
    # DNSSEC validation status for.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The new value that you are specifying for DNSSEC validation for the
    # VPC. The value can be `ENABLE` 			or `DISABLE`. Be aware that it can
    # take time for a validation status change to be completed.
    member validation : (AWS::Route53Resolver::Validation | ::String), "Validation", converter: AWS::Route53Resolver::Converters::Validation, required: true

    define_shape_methods
  end

  class UpdateResolverDnssecConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A complex type that contains settings for the specified DNSSEC
    # configuration.
    member resolver_dnssec_config : AWS::Route53Resolver::ResolverDnssecConfig, "ResolverDNSSECConfig"

    define_shape_methods
  end

  class UpdateResolverEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Resolver endpoint that you want to update.
    member resolver_endpoint_id : ::String, "ResolverEndpointId", required: true

    # The name of the Resolver endpoint that you want to update.
    member name : ::String, "Name"

    # Specifies the endpoint type for what type of IP address the endpoint
    # uses to forward DNS queries.
    #
    # Updating to `IPV6` type isn't currently supported.
    member resolver_endpoint_type : (AWS::Route53Resolver::ResolverEndpointType | ::String), "ResolverEndpointType", converter: AWS::Route53Resolver::Converters::ResolverEndpointType

    # Specifies the IPv6 address when you update the Resolver endpoint from
    # IPv4 to dual-stack. 			If you don't specify an IPv6 address, one will
    # be automatically chosen from your subnet.
    member update_ip_addresses : ::Array(AWS::Route53Resolver::UpdateIpAddress), "UpdateIpAddresses"

    # The protocols you want to use for the endpoint. DoH-FIPS is applicable
    # for default inbound endpoints only.
    #
    # For a default inbound endpoint you can apply the protocols as follows:
    #
    # - Do53 and DoH in combination.
    # - Do53 and DoH-FIPS in combination.
    # - Do53 alone.
    # - DoH alone.
    # - DoH-FIPS alone.
    # - None, which is treated as Do53.
    #
    # For a delegation inbound endpoint you can use Do53 only.
    #
    # For an outbound endpoint you can apply the protocols as follows:
    #
    # - Do53 and DoH in combination.
    # - Do53 alone.
    # - DoH alone.
    # - None, which is treated as Do53.
    #
    # **Important:**
    #
    # You can't change the protocol of an inbound endpoint directly from
    # only Do53 to only DoH, or DoH-FIPS. 			This is to prevent a sudden
    # disruption to incoming traffic that 			relies on Do53. To change the
    # protocol from Do53 to DoH, or DoH-FIPS, you must 			first enable both
    # Do53 and DoH, or Do53 and DoH-FIPS, to make sure that all incoming
    # traffic 			has transferred to using the DoH protocol, or DoH-FIPS, and
    # then remove the 			Do53.
    member protocols : ::Array((AWS::Route53Resolver::Protocol | ::String)), "Protocols", converter: ::JSON::ArrayConverter(AWS::Route53Resolver::Converters::Protocol)

    # Updates whether RNI enhanced metrics are enabled for the Resolver
    # endpoints. 		When set to true, one-minute granular metrics are
    # published in CloudWatch for each RNI associated with this endpoint.
    # 		When set to false, metrics are not published.
    #
    # **Note:**
    #
    # Standard CloudWatch pricing and charges are applied for using the
    # Route 53 Resolver 	endpoint RNI enhanced metrics. For more
    # information, see [Detailed
    # metrics](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/monitoring-resolver-with-cloudwatch.html).
    member rni_enhanced_metrics_enabled : ::Bool, "RniEnhancedMetricsEnabled"

    # Updates whether target name server metrics are enabled for the
    # outbound Resolver endpoints. 		When set to true, one-minute granular
    # metrics are published in CloudWatch for each target name server
    # associated with this endpoint. 		When set to false, metrics are not
    # published. This setting is not supported for inbound Resolver
    # endpoints.
    #
    # **Note:**
    #
    # Standard CloudWatch pricing and charges are applied for using the
    # Route 53 Resolver 	endpoint target name server metrics. For more
    # information, see [Detailed
    # metrics](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/monitoring-resolver-with-cloudwatch.html).
    member target_name_server_metrics_enabled : ::Bool, "TargetNameServerMetricsEnabled"

    # Specifies whether DNS64 is enabled for the inbound Resolver endpoint.
    # When set to `true`, Route 53 Resolver 			synthesizes AAAA (IPv6)
    # records for IPv4-only services by prepending the `64:ff9b::/96` prefix
    # to the IPv4 address. 			This enables IPv6-only clients that send
    # queries through the inbound endpoint to reach IPv4-only services.
    # 			DNS64 works with NAT64 to provide complete IPv6-to-IPv4
    # translation.
    member dns64_enabled : ::Bool, "Dns64Enabled"

    # Specifies whether IPv6 internet access is enabled for the outbound
    # Resolver endpoint. When set to `true`, 			the endpoint elastic network
    # interfaces (ENIs) can forward DNS queries to public IPv6 targets
    # through an internet gateway.
    #
    # **Important:**
    #
    # When you enable IPv6 internet access, use network controls like
    # security groups, NACLs, or egress-only internet gateways 				to
    # protect the endpoint ENIs from unsolicited ingress traffic. Be aware
    # that some network controls can affect DNS query 				throughput due to
    # connection tracking. For more information, see 				[Amazon EC2
    # security group connection
    # tracking](https://docs.aws.amazon.com/ec2/latest/userguide/security-group-connection-tracking.html)
    # 				and [Resolver endpoint
    # scaling](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/best-practices-resolver-endpoint-scaling.html).
    member ipv6_internet_access_enabled : ::Bool, "Ipv6InternetAccessEnabled"

    define_shape_methods
  end

  class UpdateResolverEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response to an `UpdateResolverEndpoint` request.
    member resolver_endpoint : AWS::Route53Resolver::ResolverEndpoint, "ResolverEndpoint"

    define_shape_methods
  end

  class UpdateResolverRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Resolver rule that you want to update.
    member resolver_rule_id : ::String, "ResolverRuleId", required: true

    # **Required.**
    # The new settings for the Resolver rule.
    member config : AWS::Route53Resolver::ResolverRuleConfig, "Config", required: true

    define_shape_methods
  end

  class UpdateResolverRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response to an `UpdateResolverRule` request.
    member resolver_rule : AWS::Route53Resolver::ResolverRule, "ResolverRule"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Resolver::Validation, Validation,
    {Enable, "ENABLE", ""},
    {Disable, "DISABLE", ""},
    {UseLocalResourceSetting, "USE_LOCAL_RESOURCE_SETTING", ""},
  )

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You have provided an invalid command. If you ran the
  # `UpdateFirewallDomains` request. supported values are `ADD`,
  # 			`REMOVE`, or `REPLACE` a domain.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
