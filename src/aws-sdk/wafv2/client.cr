require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::WAFV2
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSWAF_20190729", "wafv2", "1.1", config, sdk_id: "WAFV2")
    end

    # Associates a web ACL with a resource, to protect the resource.
    #
    # Use this for all resource types except for Amazon CloudFront
    # distributions. For Amazon CloudFront, call `UpdateDistribution` for
    # the distribution and provide the Amazon Resource Name (ARN) of the web
    # ACL in the web ACL ID. For information, see
    # [UpdateDistribution](https://docs.aws.amazon.com/cloudfront/latest/APIReference/API_UpdateDistribution.html)
    # in the *Amazon CloudFront Developer Guide*.
    #
    # **Required permissions for customer-managed IAM policies**
    #
    # This call requires permissions that are specific to the protected
    # resource type. For details, see [Permissions for
    # AssociateWebACL](https://docs.aws.amazon.com/waf/latest/developerguide/security_iam_service-with-iam.html#security_iam_action-AssociateWebACL)
    # in the *WAF Developer Guide*.
    #
    # **Temporary inconsistencies during updates**
    #
    # When you create or change a web ACL or other WAF resources, the
    # changes take a small amount of time to propagate to all areas where
    # the resources are stored. The propagation time can be from a few
    # seconds to a number of minutes.
    #
    # The following are examples of the temporary inconsistencies that you
    # might notice during change propagation:
    #
    # - After you create a web ACL, if you try to associate it with a
    #   resource, you might get an exception indicating that the web ACL is
    #   unavailable.
    # - After you add a rule group to a web ACL, the new rule group rules
    #   might be in effect in one area where the web ACL is used and not in
    #   another.
    # - After you change a rule action setting, you might see the old action
    #   in some places and the new action in others.
    # - After you add an IP address to an IP set that is in use in a
    #   blocking rule, the new address might be blocked in one area while
    #   still allowed in another.
    json_operation associate_web_acl, "AssociateWebACL", ::AWS::WAFV2::AssociateWebACLRequest, ::AWS::WAFV2::AssociateWebACLResponse,
      errors: [WAFFeatureNotIncludedInPricingPlanException, WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFLimitsExceededException, WAFNonexistentItemException, WAFUnavailableEntityException]

    # Returns the web ACL capacity unit (WCU) requirements for a specified
    # scope and set of rules. You can use this to check the capacity
    # requirements for the rules you want to use in a RuleGroup or WebACL.
    #
    # WAF uses WCUs to calculate and control the operating resources that
    # are used to run your rules, rule groups, and web ACLs. WAF calculates
    # capacity differently for each rule type, to reflect the relative cost
    # of each rule. Simple rules that cost little to run use fewer WCUs than
    # more complex rules 				that use more processing power. 				Rule group
    # capacity is fixed at creation, which helps users plan their web ACL
    # WCU usage when they use a rule group. For more information, see [WAF
    # web ACL capacity units
    # (WCU)](https://docs.aws.amazon.com/waf/latest/developerguide/aws-waf-capacity-units.html)
    # in the *WAF Developer Guide*.
    json_operation check_capacity, "CheckCapacity", ::AWS::WAFV2::CheckCapacityRequest, ::AWS::WAFV2::CheckCapacityResponse,
      errors: [WAFExpiredManagedRuleGroupVersionException, WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFInvalidResourceException, WAFLimitsExceededException, WAFNonexistentItemException, WAFSubscriptionNotFoundException, WAFUnavailableEntityException]

    # Creates an API key that contains a set of token domains.
    #
    # API keys are required for the integration of the CAPTCHA API in your
    # JavaScript client applications. The API lets you customize the
    # placement and characteristics of the CAPTCHA puzzle for your end
    # users. For more information about the CAPTCHA JavaScript integration,
    # see [WAF client application
    # integration](https://docs.aws.amazon.com/waf/latest/developerguide/waf-application-integration.html)
    # in the *WAF Developer Guide*.
    #
    # You can use a single key for up to 5 domains. After you generate a
    # key, you can copy it for use in your JavaScript integration.
    json_operation create_api_key, "CreateAPIKey", ::AWS::WAFV2::CreateAPIKeyRequest, ::AWS::WAFV2::CreateAPIKeyResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFLimitsExceededException]

    # Creates an IPSet, which you use to identify web requests that
    # originate from specific IP addresses or ranges of IP addresses. For
    # example, if you're receiving a lot of requests from a ranges of IP
    # addresses, you can configure WAF to block them using an IPSet that
    # lists those IP addresses.
    json_operation create_ip_set, "CreateIPSet", ::AWS::WAFV2::CreateIPSetRequest, ::AWS::WAFV2::CreateIPSetResponse,
      errors: [WAFDuplicateItemException, WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFLimitsExceededException, WAFOptimisticLockException, WAFTagOperationException, WAFTagOperationInternalErrorException]

    # Creates a RegexPatternSet, which you reference in a
    # RegexPatternSetReferenceStatement, to have WAF inspect a web request
    # component for the specified patterns.
    json_operation create_regex_pattern_set, "CreateRegexPatternSet", ::AWS::WAFV2::CreateRegexPatternSetRequest, ::AWS::WAFV2::CreateRegexPatternSetResponse,
      errors: [WAFDuplicateItemException, WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFLimitsExceededException, WAFOptimisticLockException, WAFTagOperationException, WAFTagOperationInternalErrorException]

    # Creates a RuleGroup per the specifications provided.
    #
    # A rule group defines a collection of rules to inspect and control web
    # requests that you can use in a WebACL. When you create a rule group,
    # you define an immutable capacity limit. If you update a rule group,
    # you must stay within the capacity. This allows others to reuse the
    # rule group with confidence in its capacity requirements.
    json_operation create_rule_group, "CreateRuleGroup", ::AWS::WAFV2::CreateRuleGroupRequest, ::AWS::WAFV2::CreateRuleGroupResponse,
      errors: [WAFDuplicateItemException, WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFLimitsExceededException, WAFNonexistentItemException, WAFOptimisticLockException, WAFSubscriptionNotFoundException, WAFTagOperationException, WAFTagOperationInternalErrorException, WAFUnavailableEntityException]

    # Creates a WebACL per the specifications provided.
    #
    # A web ACL defines a collection of rules to use to inspect and control
    # web requests. Each rule has a statement that defines what to look for
    # in web requests and an action that WAF applies to requests that match
    # the statement. In the web ACL, you assign a default action to take
    # (allow, block) for any request that does not match any of the rules.
    # The rules in a web ACL can be a combination of the types Rule,
    # RuleGroup, and managed rule group. You can associate a web ACL with
    # one or more Amazon Web Services resources to protect. The resource
    # types include Amazon CloudFront distribution, Amazon API Gateway REST
    # API, Application Load Balancer, Elastic Load Balancing for Envoy
    # proxy, AppSync GraphQL API, Amazon Cognito user pool, App Runner
    # service, Amplify application, Amazon Web Services Amplify Gen 3
    # application, Amazon Web Services Verified Access instance, and Amazon
    # Bedrock AgentCore Gateway.
    json_operation create_web_acl, "CreateWebACL", ::AWS::WAFV2::CreateWebACLRequest, ::AWS::WAFV2::CreateWebACLResponse,
      errors: [WAFConfigurationWarningException, WAFDuplicateItemException, WAFExpiredManagedRuleGroupVersionException, WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFInvalidResourceException, WAFLimitsExceededException, WAFNonexistentItemException, WAFOptimisticLockException, WAFSubscriptionNotFoundException, WAFTagOperationException, WAFTagOperationInternalErrorException, WAFUnavailableEntityException]

    # Deletes the specified API key.
    #
    # After you delete a key, it can take up to 24 hours for WAF to disallow
    # use of the key in all regions.
    json_operation delete_api_key, "DeleteAPIKey", ::AWS::WAFV2::DeleteAPIKeyRequest, ::AWS::WAFV2::DeleteAPIKeyResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException, WAFOptimisticLockException]

    # Deletes all rule groups that are managed by Firewall Manager from the
    # specified WebACL.
    #
    # You can only use this if `ManagedByFirewallManager` and
    # `RetrofittedByFirewallManager` are both false in the web ACL.
    json_operation delete_firewall_manager_rule_groups, "DeleteFirewallManagerRuleGroups", ::AWS::WAFV2::DeleteFirewallManagerRuleGroupsRequest, ::AWS::WAFV2::DeleteFirewallManagerRuleGroupsResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException, WAFOptimisticLockException]

    # Deletes the specified IPSet.
    json_operation delete_ip_set, "DeleteIPSet", ::AWS::WAFV2::DeleteIPSetRequest, ::AWS::WAFV2::DeleteIPSetResponse,
      errors: [WAFAssociatedItemException, WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException, WAFOptimisticLockException, WAFTagOperationException, WAFTagOperationInternalErrorException]

    # Deletes the LoggingConfiguration from the specified web ACL.
    json_operation delete_logging_configuration, "DeleteLoggingConfiguration", ::AWS::WAFV2::DeleteLoggingConfigurationRequest, ::AWS::WAFV2::DeleteLoggingConfigurationResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException, WAFOptimisticLockException]

    # Permanently deletes an IAM policy from the specified rule group.
    #
    # You must be the owner of the rule group to perform this operation.
    json_operation delete_permission_policy, "DeletePermissionPolicy", ::AWS::WAFV2::DeletePermissionPolicyRequest, ::AWS::WAFV2::DeletePermissionPolicyResponse,
      errors: [WAFInternalErrorException, WAFInvalidParameterException, WAFNonexistentItemException]

    # Deletes the specified RegexPatternSet.
    json_operation delete_regex_pattern_set, "DeleteRegexPatternSet", ::AWS::WAFV2::DeleteRegexPatternSetRequest, ::AWS::WAFV2::DeleteRegexPatternSetResponse,
      errors: [WAFAssociatedItemException, WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException, WAFOptimisticLockException, WAFTagOperationException, WAFTagOperationInternalErrorException]

    # Deletes the specified RuleGroup.
    json_operation delete_rule_group, "DeleteRuleGroup", ::AWS::WAFV2::DeleteRuleGroupRequest, ::AWS::WAFV2::DeleteRuleGroupResponse,
      errors: [WAFAssociatedItemException, WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException, WAFOptimisticLockException, WAFTagOperationException, WAFTagOperationInternalErrorException]

    # Deletes the specified WebACL.
    #
    # You can only use this if `ManagedByFirewallManager` is false in the
    # web ACL.
    #
    # **Note:**
    #
    # Before deleting any web ACL, first disassociate it from all resources.
    #
    # - To retrieve a list of the resources that are associated with a web
    #   ACL, use the following calls: For Amazon CloudFront distributions,
    #   use the CloudFront call `ListDistributionsByWebACLId`. For
    #   information, see
    #   [ListDistributionsByWebACLId](https://docs.aws.amazon.com/cloudfront/latest/APIReference/API_ListDistributionsByWebACLId.html)
    #   in the *Amazon CloudFront API Reference*.
    # - For all other resources, call ListResourcesForWebACL.
    #
    # To disassociate a resource from a web ACL, use the following calls:
    #
    # - For Amazon CloudFront distributions, provide an empty web ACL ID in
    #   the CloudFront call `UpdateDistribution`. For information, see
    #   [UpdateDistribution](https://docs.aws.amazon.com/cloudfront/latest/APIReference/API_UpdateDistribution.html)
    #   in the *Amazon CloudFront API Reference*.
    # - For all other resources, call DisassociateWebACL.
    json_operation delete_web_acl, "DeleteWebACL", ::AWS::WAFV2::DeleteWebACLRequest, ::AWS::WAFV2::DeleteWebACLResponse,
      errors: [WAFAssociatedItemException, WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException, WAFOptimisticLockException, WAFTagOperationException, WAFTagOperationInternalErrorException]

    # Provides high-level information for the Amazon Web Services Managed
    # Rules rule groups and Amazon Web Services Marketplace managed rule
    # groups.
    json_operation describe_all_managed_products, "DescribeAllManagedProducts", ::AWS::WAFV2::DescribeAllManagedProductsRequest, ::AWS::WAFV2::DescribeAllManagedProductsResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException]

    # Provides high-level information for the managed rule groups owned by a
    # specific vendor.
    json_operation describe_managed_products_by_vendor, "DescribeManagedProductsByVendor", ::AWS::WAFV2::DescribeManagedProductsByVendorRequest, ::AWS::WAFV2::DescribeManagedProductsByVendorResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException]

    # Provides high-level information for a managed rule group, including
    # descriptions of the rules.
    json_operation describe_managed_rule_group, "DescribeManagedRuleGroup", ::AWS::WAFV2::DescribeManagedRuleGroupRequest, ::AWS::WAFV2::DescribeManagedRuleGroupResponse,
      errors: [WAFExpiredManagedRuleGroupVersionException, WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFInvalidResourceException, WAFNonexistentItemException]

    # Disassociates the specified resource from its web ACL association, if
    # it has one.
    #
    # Use this for all resource types except for Amazon CloudFront
    # distributions. For Amazon CloudFront, call `UpdateDistribution` for
    # the distribution and provide an empty web ACL ID. For information, see
    # [UpdateDistribution](https://docs.aws.amazon.com/cloudfront/latest/APIReference/API_UpdateDistribution.html)
    # in the *Amazon CloudFront API Reference*.
    #
    # **Required permissions for customer-managed IAM policies**
    #
    # This call requires permissions that are specific to the protected
    # resource type. For details, see [Permissions for
    # DisassociateWebACL](https://docs.aws.amazon.com/waf/latest/developerguide/security_iam_service-with-iam.html#security_iam_action-DisassociateWebACL)
    # in the *WAF Developer Guide*.
    json_operation disassociate_web_acl, "DisassociateWebACL", ::AWS::WAFV2::DisassociateWebACLRequest, ::AWS::WAFV2::DisassociateWebACLResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException]

    # Generates a presigned download URL for the specified release of the
    # mobile SDK.
    #
    # The mobile SDK is not generally available. Customers who have access
    # to the mobile SDK can use it to establish and manage WAF tokens for
    # use in HTTP(S) requests from a mobile device to WAF. For more
    # information, see [WAF client application
    # integration](https://docs.aws.amazon.com/waf/latest/developerguide/waf-application-integration.html)
    # in the *WAF Developer Guide*.
    json_operation generate_mobile_sdk_release_url, "GenerateMobileSdkReleaseUrl", ::AWS::WAFV2::GenerateMobileSdkReleaseUrlRequest, ::AWS::WAFV2::GenerateMobileSdkReleaseUrlResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException]

    # Returns your API key in decrypted form. Use this to check the token
    # domains that you have defined for the key.
    #
    # API keys are required for the integration of the CAPTCHA API in your
    # JavaScript client applications. The API lets you customize the
    # placement and characteristics of the CAPTCHA puzzle for your end
    # users. For more information about the CAPTCHA JavaScript integration,
    # see [WAF client application
    # integration](https://docs.aws.amazon.com/waf/latest/developerguide/waf-application-integration.html)
    # in the *WAF Developer Guide*.
    json_operation get_decrypted_api_key, "GetDecryptedAPIKey", ::AWS::WAFV2::GetDecryptedAPIKeyRequest, ::AWS::WAFV2::GetDecryptedAPIKeyResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFInvalidResourceException, WAFNonexistentItemException]

    # Retrieves the details of the specified event for the specified web
    # ACL, including the event actors that are associated with the event and
    # the event timeline. Currently, this operation supports API Security
    # Amazon Web Services Managed Rules.
    json_operation get_event, "GetEvent", ::AWS::WAFV2::GetEventRequest, ::AWS::WAFV2::GetEventResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException]

    # Retrieves the details of the specified event actor. An event actor is
    # a client that is associated with one or more events. The details
    # include the latest observed attributes of the event actor, the events
    # that it's associated with, and the history of changes to its
    # attributes. Currently, this operation supports API Security Amazon Web
    # Services Managed Rules.
    json_operation get_event_actor, "GetEventActor", ::AWS::WAFV2::GetEventActorRequest, ::AWS::WAFV2::GetEventActorResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException]

    # Retrieves the specified IPSet.
    json_operation get_ip_set, "GetIPSet", ::AWS::WAFV2::GetIPSetRequest, ::AWS::WAFV2::GetIPSetResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException]

    # Returns the LoggingConfiguration for the specified web ACL.
    json_operation get_logging_configuration, "GetLoggingConfiguration", ::AWS::WAFV2::GetLoggingConfigurationRequest, ::AWS::WAFV2::GetLoggingConfigurationResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException]

    # Retrieves the specified managed rule set.
    #
    # **Note:**
    #
    # This is intended for use only by vendors of managed rule sets. Vendors
    # are Amazon Web Services and Amazon Web Services Marketplace sellers.
    #
    # Vendors, you can use the managed rule set APIs to provide controlled
    # rollout of your versioned managed rule group offerings for your
    # customers. The APIs are `ListManagedRuleSets`, `GetManagedRuleSet`,
    # `PutManagedRuleSetVersions`, and
    # `UpdateManagedRuleSetVersionExpiryDate`.
    json_operation get_managed_rule_set, "GetManagedRuleSet", ::AWS::WAFV2::GetManagedRuleSetRequest, ::AWS::WAFV2::GetManagedRuleSetResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException]

    # Retrieves information for the specified mobile SDK release, including
    # release notes and tags.
    #
    # The mobile SDK is not generally available. Customers who have access
    # to the mobile SDK can use it to establish and manage WAF tokens for
    # use in HTTP(S) requests from a mobile device to WAF. For more
    # information, see [WAF client application
    # integration](https://docs.aws.amazon.com/waf/latest/developerguide/waf-application-integration.html)
    # in the *WAF Developer Guide*.
    json_operation get_mobile_sdk_release, "GetMobileSdkRelease", ::AWS::WAFV2::GetMobileSdkReleaseRequest, ::AWS::WAFV2::GetMobileSdkReleaseResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException]

    # Returns the IAM policy that is attached to the specified rule group.
    #
    # You must be the owner of the rule group to perform this operation.
    json_operation get_permission_policy, "GetPermissionPolicy", ::AWS::WAFV2::GetPermissionPolicyRequest, ::AWS::WAFV2::GetPermissionPolicyResponse,
      errors: [WAFInternalErrorException, WAFInvalidParameterException, WAFNonexistentItemException]

    # Retrieves the IP addresses that are currently blocked by a rate-based
    # rule instance. This is only available for rate-based rules that
    # aggregate solely on the IP address or on the forwarded IP address.
    #
    # The maximum number of addresses that can be blocked for a single
    # rate-based rule instance is 10,000. If more than 10,000 addresses
    # exceed the rate limit, those with the highest rates are blocked.
    #
    # For a rate-based rule that you've defined inside a rule group, provide
    # the name of the rule group reference statement in your request, in
    # addition to the rate-based rule name and the web ACL name.
    #
    # WAF monitors web requests and manages keys independently for each
    # unique combination of web ACL, optional rule group, and rate-based
    # rule. For example, if you define a rate-based rule inside a rule
    # group, and then use the rule group in a web ACL, WAF monitors web
    # requests and manages keys for that web ACL, rule group reference
    # statement, and rate-based rule instance. If you use the same rule
    # group in a second web ACL, WAF monitors web requests and manages keys
    # for this second usage completely independent of your first.
    json_operation get_rate_based_statement_managed_keys, "GetRateBasedStatementManagedKeys", ::AWS::WAFV2::GetRateBasedStatementManagedKeysRequest, ::AWS::WAFV2::GetRateBasedStatementManagedKeysResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException, WAFUnsupportedAggregateKeyTypeException]

    # Retrieves the specified RegexPatternSet.
    json_operation get_regex_pattern_set, "GetRegexPatternSet", ::AWS::WAFV2::GetRegexPatternSetRequest, ::AWS::WAFV2::GetRegexPatternSetResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException]

    # Retrieves ranked monetization statistics. Use the `StatisticType`
    # parameter to specify the ranking: `TOP_SOURCES_BY_REVENUE` for top
    # sources by revenue, or `TOP_PATHS_BY_REVENUE` for top content paths by
    # revenue. This operation is only available for `CLOUDFRONT` scope. The
    # maximum supported time window is 90 days. When no `CurrencyMode`
    # filter is provided, results default to `REAL`. To retrieve test data,
    # include a `CurrencyMode` filter with the value `TEST`.
    json_operation get_revenue_statistics, "GetRevenueStatistics", ::AWS::WAFV2::GetRevenueStatisticsRequest, ::AWS::WAFV2::GetRevenueStatisticsResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException]

    # Retrieves a summary of monetization revenue for the specified time
    # window. Returns total revenue, revenue by verification tier, total
    # settlements, and total HTTP 402 responses served. This operation is
    # only available for `CLOUDFRONT` scope. The maximum supported time
    # window is 90 days. When no `CurrencyMode` filter is provided, results
    # default to `REAL`. To retrieve test data, include a `CurrencyMode`
    # filter with the value `TEST`.
    json_operation get_revenue_statistics_summary, "GetRevenueStatisticsSummary", ::AWS::WAFV2::GetRevenueStatisticsSummaryRequest, ::AWS::WAFV2::GetRevenueStatisticsSummaryResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException]

    # Retrieves time series data for monetization revenue. Returns data
    # points aggregated at the specified interval for the given time window.
    # This operation is only available for `CLOUDFRONT` scope. The maximum
    # supported time window is 90 days. When no `CurrencyMode` filter is
    # provided, results default to `REAL`. To retrieve test data, include a
    # `CurrencyMode` filter with the value `TEST`.
    json_operation get_revenue_statistics_time_series, "GetRevenueStatisticsTimeSeries", ::AWS::WAFV2::GetRevenueStatisticsTimeSeriesRequest, ::AWS::WAFV2::GetRevenueStatisticsTimeSeriesResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException]

    # Retrieves the specified RuleGroup.
    json_operation get_rule_group, "GetRuleGroup", ::AWS::WAFV2::GetRuleGroupRequest, ::AWS::WAFV2::GetRuleGroupResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException]

    # Gets detailed information about a specified number of requests--a
    # sample--that WAF randomly selects from among the first 5,000 requests
    # that your Amazon Web Services resource received during a time range
    # that you choose. You can specify a sample size of up to 500 requests,
    # and you can specify any time range in the previous three hours.
    #
    # `GetSampledRequests` returns a time range, which is usually the time
    # range that you specified. However, if your resource (such as a
    # CloudFront distribution) received 5,000 requests before the specified
    # time range elapsed, `GetSampledRequests` returns an updated time
    # range. This new time range indicates the actual period during which
    # WAF selected the requests in the sample.
    json_operation get_sampled_requests, "GetSampledRequests", ::AWS::WAFV2::GetSampledRequestsRequest, ::AWS::WAFV2::GetSampledRequestsResponse,
      errors: [WAFInternalErrorException, WAFInvalidParameterException, WAFNonexistentItemException]

    # Retrieves aggregated statistics about the top URI paths accessed by
    # bot traffic for a specified web ACL and time window. You can use this
    # operation to analyze which paths on your web application receive the
    # most bot traffic and identify the specific bots accessing those paths.
    # The operation supports filtering by bot category, organization, or
    # name, and allows you to drill down into specific path prefixes to view
    # detailed URI-level statistics.
    json_operation get_top_path_statistics_by_traffic, "GetTopPathStatisticsByTraffic", ::AWS::WAFV2::GetTopPathStatisticsByTrafficRequest, ::AWS::WAFV2::GetTopPathStatisticsByTrafficResponse,
      errors: [WAFFeatureNotIncludedInPricingPlanException, WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException]

    # Retrieves the specified WebACL.
    json_operation get_web_acl, "GetWebACL", ::AWS::WAFV2::GetWebACLRequest, ::AWS::WAFV2::GetWebACLResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException]

    # Retrieves the WebACL for the specified resource.
    #
    # This call uses `GetWebACL`, to verify that your account has permission
    # to access the retrieved web ACL. If you get an error that indicates
    # that your account isn't authorized to perform `wafv2:GetWebACL` on the
    # resource, that error won't be included in your CloudTrail event
    # history.
    #
    # For Amazon CloudFront, don't use this call. Instead, call the
    # CloudFront action `GetDistributionConfig`. For information, see
    # [GetDistributionConfig](https://docs.aws.amazon.com/cloudfront/latest/APIReference/API_GetDistributionConfig.html)
    # in the *Amazon CloudFront API Reference*.
    #
    # **Required permissions for customer-managed IAM policies**
    #
    # This call requires permissions that are specific to the protected
    # resource type. For details, see [Permissions for
    # GetWebACLForResource](https://docs.aws.amazon.com/waf/latest/developerguide/security_iam_service-with-iam.html#security_iam_action-GetWebACLForResource)
    # in the *WAF Developer Guide*.
    json_operation get_web_acl_for_resource, "GetWebACLForResource", ::AWS::WAFV2::GetWebACLForResourceRequest, ::AWS::WAFV2::GetWebACLForResourceResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException, WAFUnavailableEntityException]

    # Retrieves a list of the API keys that you've defined for the specified
    # scope.
    #
    # API keys are required for the integration of the CAPTCHA API in your
    # JavaScript client applications. The API lets you customize the
    # placement and characteristics of the CAPTCHA puzzle for your end
    # users. For more information about the CAPTCHA JavaScript integration,
    # see [WAF client application
    # integration](https://docs.aws.amazon.com/waf/latest/developerguide/waf-application-integration.html)
    # in the *WAF Developer Guide*.
    json_operation list_api_keys, "ListAPIKeys", ::AWS::WAFV2::ListAPIKeysRequest, ::AWS::WAFV2::ListAPIKeysResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFInvalidResourceException]

    # Retrieves an array of managed rule groups that are available for you
    # to use. This list includes all Amazon Web Services Managed Rules rule
    # groups and all of the Amazon Web Services Marketplace managed rule
    # groups that you're subscribed to.
    json_operation list_available_managed_rule_groups, "ListAvailableManagedRuleGroups", ::AWS::WAFV2::ListAvailableManagedRuleGroupsRequest, ::AWS::WAFV2::ListAvailableManagedRuleGroupsResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException]

    # Returns a list of the available versions for the specified managed
    # rule group.
    json_operation list_available_managed_rule_group_versions, "ListAvailableManagedRuleGroupVersions", ::AWS::WAFV2::ListAvailableManagedRuleGroupVersionsRequest, ::AWS::WAFV2::ListAvailableManagedRuleGroupVersionsResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException]

    # Retrieves a paginated list of the event actors in your account that
    # are associated with events in the specified time window. An event
    # actor is a client that is associated with one or more events. The
    # operation returns up to the top 100 event actors by event count.
    # Results are paginated. Use the `NextMarker` value from the response to
    # retrieve the next batch of results. Currently, this operation supports
    # API Security Amazon Web Services Managed Rules.
    json_operation list_event_actors, "ListEventActors", ::AWS::WAFV2::ListEventActorsRequest, ::AWS::WAFV2::ListEventActorsResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException]

    # Retrieves a paginated list of event summaries for your account. Use
    # this operation to monitor and investigate potential threats to the
    # resources that your web ACLs protect. Results are paginated. Use the
    # `NextMarker` value from the response to retrieve the next batch of
    # results. Currently, this operation supports API Security Amazon Web
    # Services Managed Rules.
    #
    # You can filter the results by time window, event category, resource,
    # and API pattern, and sort them by start time, end time, or confidence.
    #
    # To retrieve the events for a single web ACL, use ListEventsByWebACL.
    # To retrieve the full details of a single event, use GetEvent.
    json_operation list_events, "ListEvents", ::AWS::WAFV2::ListEventsRequest, ::AWS::WAFV2::ListEventsResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException]

    # Retrieves a paginated list of event summaries for the specified web
    # ACL. Use this operation to monitor and investigate potential threats
    # to the resources that the web ACL protects. Results are paginated. Use
    # the `NextMarker` value from the response to retrieve the next batch of
    # results. Currently, this operation supports API Security Amazon Web
    # Services Managed Rules.
    #
    # You can filter the results by time window, event category, resource,
    # and API pattern, and sort them by start time, end time, or confidence.
    #
    # To retrieve the events for all of the web ACLs in your account, use
    # ListEvents. To retrieve the full details of a single event, use
    # GetEvent.
    json_operation list_events_by_web_acl, "ListEventsByWebACL", ::AWS::WAFV2::ListEventsByWebACLRequest, ::AWS::WAFV2::ListEventsByWebACLResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException]

    # Retrieves an array of IPSetSummary objects for the IP sets that you
    # manage.
    json_operation list_ip_sets, "ListIPSets", ::AWS::WAFV2::ListIPSetsRequest, ::AWS::WAFV2::ListIPSetsResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException]

    # Retrieves an array of your LoggingConfiguration objects.
    json_operation list_logging_configurations, "ListLoggingConfigurations", ::AWS::WAFV2::ListLoggingConfigurationsRequest, ::AWS::WAFV2::ListLoggingConfigurationsResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException]

    # Retrieves the managed rule sets that you own.
    #
    # **Note:**
    #
    # This is intended for use only by vendors of managed rule sets. Vendors
    # are Amazon Web Services and Amazon Web Services Marketplace sellers.
    #
    # Vendors, you can use the managed rule set APIs to provide controlled
    # rollout of your versioned managed rule group offerings for your
    # customers. The APIs are `ListManagedRuleSets`, `GetManagedRuleSet`,
    # `PutManagedRuleSetVersions`, and
    # `UpdateManagedRuleSetVersionExpiryDate`.
    json_operation list_managed_rule_sets, "ListManagedRuleSets", ::AWS::WAFV2::ListManagedRuleSetsRequest, ::AWS::WAFV2::ListManagedRuleSetsResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException]

    # Retrieves a list of the available releases for the mobile SDK and the
    # specified device platform.
    #
    # The mobile SDK is not generally available. Customers who have access
    # to the mobile SDK can use it to establish and manage WAF tokens for
    # use in HTTP(S) requests from a mobile device to WAF. For more
    # information, see [WAF client application
    # integration](https://docs.aws.amazon.com/waf/latest/developerguide/waf-application-integration.html)
    # in the *WAF Developer Guide*.
    json_operation list_mobile_sdk_releases, "ListMobileSdkReleases", ::AWS::WAFV2::ListMobileSdkReleasesRequest, ::AWS::WAFV2::ListMobileSdkReleasesResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException]

    # Retrieves an array of RegexPatternSetSummary objects for the regex
    # pattern sets that you manage.
    json_operation list_regex_pattern_sets, "ListRegexPatternSets", ::AWS::WAFV2::ListRegexPatternSetsRequest, ::AWS::WAFV2::ListRegexPatternSetsResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException]

    # Retrieves an array of the Amazon Resource Names (ARNs) for the
    # resources that are associated with the specified web ACL.
    #
    # For Amazon CloudFront, don't use this call. Instead, use the
    # CloudFront call `ListDistributionsByWebACLId`. For information, see
    # [ListDistributionsByWebACLId](https://docs.aws.amazon.com/cloudfront/latest/APIReference/API_ListDistributionsByWebACLId.html)
    # in the *Amazon CloudFront API Reference*.
    #
    # **Required permissions for customer-managed IAM policies**
    #
    # This call requires permissions that are specific to the protected
    # resource type. For details, see [Permissions for
    # ListResourcesForWebACL](https://docs.aws.amazon.com/waf/latest/developerguide/security_iam_service-with-iam.html#security_iam_action-ListResourcesForWebACL)
    # in the *WAF Developer Guide*.
    json_operation list_resources_for_web_acl, "ListResourcesForWebACL", ::AWS::WAFV2::ListResourcesForWebACLRequest, ::AWS::WAFV2::ListResourcesForWebACLResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException]

    # Retrieves an array of RuleGroupSummary objects for the rule groups
    # that you manage.
    json_operation list_rule_groups, "ListRuleGroups", ::AWS::WAFV2::ListRuleGroupsRequest, ::AWS::WAFV2::ListRuleGroupsResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException]

    # Retrieves individual settlement transaction records for monetization.
    # Each record represents a single payment transaction between a client
    # and your protected resource. This operation is only available for
    # `CLOUDFRONT` scope. The maximum supported time window is 90 days. When
    # no `CurrencyMode` filter is provided, results default to `REAL`. To
    # retrieve test data, include a `CurrencyMode` filter with the value
    # `TEST`.
    json_operation list_settlement_records, "ListSettlementRecords", ::AWS::WAFV2::ListSettlementRecordsRequest, ::AWS::WAFV2::ListSettlementRecordsResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException]

    # Retrieves the TagInfoForResource for the specified resource. Tags are
    # key:value pairs that you can use to categorize and manage your
    # resources, for purposes like billing. For example, you might set the
    # tag key to "customer" and the value to the customer name or ID. You
    # can specify one or more tags to add to each Amazon Web Services
    # resource, up to 50 tags for a resource.
    #
    # You can tag the Amazon Web Services resources that you manage through
    # WAF: web ACLs, rule groups, IP sets, and regex pattern sets. You can't
    # manage or view tags through the WAF console.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::WAFV2::ListTagsForResourceRequest, ::AWS::WAFV2::ListTagsForResourceResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException, WAFTagOperationException, WAFTagOperationInternalErrorException]

    # Retrieves an array of WebACLSummary objects for the web ACLs that you
    # manage.
    json_operation list_web_ac_ls, "ListWebACLs", ::AWS::WAFV2::ListWebACLsRequest, ::AWS::WAFV2::ListWebACLsResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException]

    # Enables the specified LoggingConfiguration, to start logging from a
    # web ACL, according to the configuration provided.
    #
    # If you configure data protection for the web ACL, the protection
    # applies to the data that WAF sends to the logs.
    #
    # **Note:**
    #
    # This operation completely replaces any mutable specifications that you
    # already have for a logging configuration with the ones that you
    # provide to this call.
    #
    # To modify an existing logging configuration, do the following:
    #
    # - Retrieve it by calling GetLoggingConfiguration
    # - Update its settings as needed
    # - Provide the complete logging configuration specification to this
    #   call
    #
    # **Note:**
    #
    # You can define one logging destination per web ACL.
    #
    # You can access information about the traffic that WAF inspects using
    # the following steps:
    #
    # - Create your logging destination. You can use an Amazon CloudWatch
    #   Logs log group, an Amazon Simple Storage Service (Amazon S3) bucket,
    #   or an Amazon Kinesis Data Firehose. The name that you give the
    #   destination must start with `aws-waf-logs-`. Depending on the type
    #   of destination, you might need to configure additional settings or
    #   permissions. For configuration requirements and pricing information
    #   for each destination type, see [Logging web ACL
    #   traffic](https://docs.aws.amazon.com/waf/latest/developerguide/logging.html)
    #   in the *WAF Developer Guide*.
    # - Associate your logging destination to your web ACL using a
    #   `PutLoggingConfiguration` request.
    #
    # When you successfully enable logging using a `PutLoggingConfiguration`
    # request, WAF creates an additional role or policy that is required to
    # write logs to the logging destination. For an Amazon CloudWatch Logs
    # log group, WAF creates a resource policy on the log group. For an
    # Amazon S3 bucket, WAF creates a bucket policy. For an Amazon Kinesis
    # Data Firehose, WAF creates a service-linked role.
    #
    # For additional information about web ACL logging, see [Logging web ACL
    # traffic
    # information](https://docs.aws.amazon.com/waf/latest/developerguide/logging.html)
    # in the *WAF Developer Guide*.
    json_operation put_logging_configuration, "PutLoggingConfiguration", ::AWS::WAFV2::PutLoggingConfigurationRequest, ::AWS::WAFV2::PutLoggingConfigurationResponse,
      errors: [WAFFeatureNotIncludedInPricingPlanException, WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFLimitsExceededException, WAFLogDestinationPermissionIssueException, WAFNonexistentItemException, WAFOptimisticLockException, WAFServiceLinkedRoleErrorException]

    # Defines the versions of your managed rule set that you are offering to
    # the customers. Customers see your offerings as managed rule groups
    # with versioning.
    #
    # **Note:**
    #
    # This is intended for use only by vendors of managed rule sets. Vendors
    # are Amazon Web Services and Amazon Web Services Marketplace sellers.
    #
    # Vendors, you can use the managed rule set APIs to provide controlled
    # rollout of your versioned managed rule group offerings for your
    # customers. The APIs are `ListManagedRuleSets`, `GetManagedRuleSet`,
    # `PutManagedRuleSetVersions`, and
    # `UpdateManagedRuleSetVersionExpiryDate`.
    #
    # Customers retrieve their managed rule group list by calling
    # ListAvailableManagedRuleGroups. The name that you provide here for
    # your managed rule set is the name the customer sees for the
    # corresponding managed rule group. Customers can retrieve the available
    # versions for a managed rule group by calling
    # ListAvailableManagedRuleGroupVersions. You provide a rule group
    # specification for each version. For each managed rule set, you must
    # specify a version that you recommend using.
    #
    # To initiate the expiration of a managed rule group version, use
    # UpdateManagedRuleSetVersionExpiryDate.
    json_operation put_managed_rule_set_versions, "PutManagedRuleSetVersions", ::AWS::WAFV2::PutManagedRuleSetVersionsRequest, ::AWS::WAFV2::PutManagedRuleSetVersionsResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException, WAFOptimisticLockException]

    # Use this to share a rule group with other accounts.
    #
    # This action attaches an IAM policy to the specified resource. You must
    # be the owner of the rule group to perform this operation.
    #
    # This action is subject to the following restrictions:
    #
    # - You can attach only one policy with each `PutPermissionPolicy`
    #   request.
    # - The ARN in the request must be a valid WAF RuleGroup ARN and the
    #   rule group must exist in the same Region.
    # - The user making the request must be the owner of the rule group.
    #
    # If a rule group has been shared with your account, you can access it
    # through the call `GetRuleGroup`, and you can reference it in
    # `CreateWebACL` and `UpdateWebACL`. Rule groups that are shared with
    # you don't appear in your WAF console rule groups listing.
    json_operation put_permission_policy, "PutPermissionPolicy", ::AWS::WAFV2::PutPermissionPolicyRequest, ::AWS::WAFV2::PutPermissionPolicyResponse,
      errors: [WAFInternalErrorException, WAFInvalidParameterException, WAFInvalidPermissionPolicyException, WAFNonexistentItemException]

    # Associates tags with the specified Amazon Web Services resource. Tags
    # are key:value pairs that you can use to categorize and manage your
    # resources, for purposes like billing. For example, you might set the
    # tag key to "customer" and the value to the customer name or ID. You
    # can specify one or more tags to add to each Amazon Web Services
    # resource, up to 50 tags for a resource.
    #
    # You can tag the Amazon Web Services resources that you manage through
    # WAF: web ACLs, rule groups, IP sets, and regex pattern sets. You can't
    # manage or view tags through the WAF console.
    json_operation tag_resource, "TagResource", ::AWS::WAFV2::TagResourceRequest, ::AWS::WAFV2::TagResourceResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFLimitsExceededException, WAFNonexistentItemException, WAFTagOperationException, WAFTagOperationInternalErrorException]

    # Disassociates tags from an Amazon Web Services resource. Tags are
    # key:value pairs that you can associate with Amazon Web Services
    # resources. For example, the tag key might be "customer" and the tag
    # value might be "companyA." You can specify one or more tags to add to
    # each container. You can add up to 50 tags to each Amazon Web Services
    # resource.
    json_operation untag_resource, "UntagResource", ::AWS::WAFV2::UntagResourceRequest, ::AWS::WAFV2::UntagResourceResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException, WAFTagOperationException, WAFTagOperationInternalErrorException]

    # Updates the specified IPSet.
    #
    # **Note:**
    #
    # This operation completely replaces the mutable specifications that you
    # already have for the IP set with the ones that you provide to this
    # call.
    #
    # To modify an IP set, do the following:
    #
    # - Retrieve it by calling GetIPSet
    # - Update its settings as needed
    # - Provide the complete IP set specification to this call
    #
    # **Temporary inconsistencies during updates**
    #
    # When you create or change a web ACL or other WAF resources, the
    # changes take a small amount of time to propagate to all areas where
    # the resources are stored. The propagation time can be from a few
    # seconds to a number of minutes.
    #
    # The following are examples of the temporary inconsistencies that you
    # might notice during change propagation:
    #
    # - After you create a web ACL, if you try to associate it with a
    #   resource, you might get an exception indicating that the web ACL is
    #   unavailable.
    # - After you add a rule group to a web ACL, the new rule group rules
    #   might be in effect in one area where the web ACL is used and not in
    #   another.
    # - After you change a rule action setting, you might see the old action
    #   in some places and the new action in others.
    # - After you add an IP address to an IP set that is in use in a
    #   blocking rule, the new address might be blocked in one area while
    #   still allowed in another.
    json_operation update_ip_set, "UpdateIPSet", ::AWS::WAFV2::UpdateIPSetRequest, ::AWS::WAFV2::UpdateIPSetResponse,
      errors: [WAFDuplicateItemException, WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFLimitsExceededException, WAFNonexistentItemException, WAFOptimisticLockException]

    # Updates the expiration information for your managed rule set. Use this
    # to initiate the expiration of a managed rule group version. After you
    # initiate expiration for a version, WAF excludes it from the response
    # to ListAvailableManagedRuleGroupVersions for the managed rule group.
    #
    # **Note:**
    #
    # This is intended for use only by vendors of managed rule sets. Vendors
    # are Amazon Web Services and Amazon Web Services Marketplace sellers.
    #
    # Vendors, you can use the managed rule set APIs to provide controlled
    # rollout of your versioned managed rule group offerings for your
    # customers. The APIs are `ListManagedRuleSets`, `GetManagedRuleSet`,
    # `PutManagedRuleSetVersions`, and
    # `UpdateManagedRuleSetVersionExpiryDate`.
    json_operation update_managed_rule_set_version_expiry_date, "UpdateManagedRuleSetVersionExpiryDate", ::AWS::WAFV2::UpdateManagedRuleSetVersionExpiryDateRequest, ::AWS::WAFV2::UpdateManagedRuleSetVersionExpiryDateResponse,
      errors: [WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFNonexistentItemException, WAFOptimisticLockException]

    # Updates the specified RegexPatternSet.
    #
    # **Note:**
    #
    # This operation completely replaces the mutable specifications that you
    # already have for the regex pattern set with the ones that you provide
    # to this call.
    #
    # To modify a regex pattern set, do the following:
    #
    # - Retrieve it by calling GetRegexPatternSet
    # - Update its settings as needed
    # - Provide the complete regex pattern set specification to this call
    #
    # **Temporary inconsistencies during updates**
    #
    # When you create or change a web ACL or other WAF resources, the
    # changes take a small amount of time to propagate to all areas where
    # the resources are stored. The propagation time can be from a few
    # seconds to a number of minutes.
    #
    # The following are examples of the temporary inconsistencies that you
    # might notice during change propagation:
    #
    # - After you create a web ACL, if you try to associate it with a
    #   resource, you might get an exception indicating that the web ACL is
    #   unavailable.
    # - After you add a rule group to a web ACL, the new rule group rules
    #   might be in effect in one area where the web ACL is used and not in
    #   another.
    # - After you change a rule action setting, you might see the old action
    #   in some places and the new action in others.
    # - After you add an IP address to an IP set that is in use in a
    #   blocking rule, the new address might be blocked in one area while
    #   still allowed in another.
    json_operation update_regex_pattern_set, "UpdateRegexPatternSet", ::AWS::WAFV2::UpdateRegexPatternSetRequest, ::AWS::WAFV2::UpdateRegexPatternSetResponse,
      errors: [WAFDuplicateItemException, WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFLimitsExceededException, WAFNonexistentItemException, WAFOptimisticLockException]

    # Updates the specified RuleGroup.
    #
    # **Note:**
    #
    # This operation completely replaces the mutable specifications that you
    # already have for the rule group with the ones that you provide to this
    # call.
    #
    # To modify a rule group, do the following:
    #
    # - Retrieve it by calling GetRuleGroup
    # - Update its settings as needed
    # - Provide the complete rule group specification to this call
    #
    # A rule group defines a collection of rules to inspect and control web
    # requests that you can use in a WebACL. When you create a rule group,
    # you define an immutable capacity limit. If you update a rule group,
    # you must stay within the capacity. This allows others to reuse the
    # rule group with confidence in its capacity requirements.
    #
    # **Temporary inconsistencies during updates**
    #
    # When you create or change a web ACL or other WAF resources, the
    # changes take a small amount of time to propagate to all areas where
    # the resources are stored. The propagation time can be from a few
    # seconds to a number of minutes.
    #
    # The following are examples of the temporary inconsistencies that you
    # might notice during change propagation:
    #
    # - After you create a web ACL, if you try to associate it with a
    #   resource, you might get an exception indicating that the web ACL is
    #   unavailable.
    # - After you add a rule group to a web ACL, the new rule group rules
    #   might be in effect in one area where the web ACL is used and not in
    #   another.
    # - After you change a rule action setting, you might see the old action
    #   in some places and the new action in others.
    # - After you add an IP address to an IP set that is in use in a
    #   blocking rule, the new address might be blocked in one area while
    #   still allowed in another.
    json_operation update_rule_group, "UpdateRuleGroup", ::AWS::WAFV2::UpdateRuleGroupRequest, ::AWS::WAFV2::UpdateRuleGroupResponse,
      errors: [WAFConfigurationWarningException, WAFDuplicateItemException, WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFLimitsExceededException, WAFNonexistentItemException, WAFOptimisticLockException, WAFSubscriptionNotFoundException, WAFUnavailableEntityException]

    # Updates the specified WebACL. While updating a web ACL, WAF provides
    # continuous coverage to the resources that you have associated with the
    # web ACL.
    #
    # **Note:**
    #
    # This operation completely replaces the mutable specifications that you
    # already have for the web ACL with the ones that you provide to this
    # call.
    #
    # To modify a web ACL, do the following:
    #
    # - Retrieve it by calling GetWebACL
    # - Update its settings as needed
    # - Provide the complete web ACL specification to this call
    #
    # A web ACL defines a collection of rules to use to inspect and control
    # web requests. Each rule has a statement that defines what to look for
    # in web requests and an action that WAF applies to requests that match
    # the statement. In the web ACL, you assign a default action to take
    # (allow, block) for any request that does not match any of the rules.
    # The rules in a web ACL can be a combination of the types Rule,
    # RuleGroup, and managed rule group. You can associate a web ACL with
    # one or more Amazon Web Services resources to protect. The resource
    # types include Amazon CloudFront distribution, Amazon API Gateway REST
    # API, Application Load Balancer, Elastic Load Balancing for Envoy
    # proxy, AppSync GraphQL API, Amazon Cognito user pool, App Runner
    # service, Amplify application, Amazon Web Services Amplify Gen 3
    # application, Amazon Web Services Verified Access instance, and Amazon
    # Bedrock AgentCore Gateway.
    #
    # **Temporary inconsistencies during updates**
    #
    # When you create or change a web ACL or other WAF resources, the
    # changes take a small amount of time to propagate to all areas where
    # the resources are stored. The propagation time can be from a few
    # seconds to a number of minutes.
    #
    # The following are examples of the temporary inconsistencies that you
    # might notice during change propagation:
    #
    # - After you create a web ACL, if you try to associate it with a
    #   resource, you might get an exception indicating that the web ACL is
    #   unavailable.
    # - After you add a rule group to a web ACL, the new rule group rules
    #   might be in effect in one area where the web ACL is used and not in
    #   another.
    # - After you change a rule action setting, you might see the old action
    #   in some places and the new action in others.
    # - After you add an IP address to an IP set that is in use in a
    #   blocking rule, the new address might be blocked in one area while
    #   still allowed in another.
    json_operation update_web_acl, "UpdateWebACL", ::AWS::WAFV2::UpdateWebACLRequest, ::AWS::WAFV2::UpdateWebACLResponse,
      errors: [WAFConfigurationWarningException, WAFDuplicateItemException, WAFExpiredManagedRuleGroupVersionException, WAFFeatureNotIncludedInPricingPlanException, WAFInternalErrorException, WAFInvalidOperationException, WAFInvalidParameterException, WAFInvalidResourceException, WAFLimitsExceededException, WAFNonexistentItemException, WAFOptimisticLockException, WAFSubscriptionNotFoundException, WAFUnavailableEntityException]

    OPERATIONS = {
      {name: :associate_web_acl, input: AssociateWebACLRequest, output: AssociateWebACLResponse, kind: :request},
      {name: :check_capacity, input: CheckCapacityRequest, output: CheckCapacityResponse, kind: :request},
      {name: :create_api_key, input: CreateAPIKeyRequest, output: CreateAPIKeyResponse, kind: :request},
      {name: :create_ip_set, input: CreateIPSetRequest, output: CreateIPSetResponse, kind: :request},
      {name: :create_regex_pattern_set, input: CreateRegexPatternSetRequest, output: CreateRegexPatternSetResponse, kind: :request},
      {name: :create_rule_group, input: CreateRuleGroupRequest, output: CreateRuleGroupResponse, kind: :request},
      {name: :create_web_acl, input: CreateWebACLRequest, output: CreateWebACLResponse, kind: :request},
      {name: :delete_api_key, input: DeleteAPIKeyRequest, output: DeleteAPIKeyResponse, kind: :request},
      {name: :delete_firewall_manager_rule_groups, input: DeleteFirewallManagerRuleGroupsRequest, output: DeleteFirewallManagerRuleGroupsResponse, kind: :request},
      {name: :delete_ip_set, input: DeleteIPSetRequest, output: DeleteIPSetResponse, kind: :request},
      {name: :delete_logging_configuration, input: DeleteLoggingConfigurationRequest, output: DeleteLoggingConfigurationResponse, kind: :request},
      {name: :delete_permission_policy, input: DeletePermissionPolicyRequest, output: DeletePermissionPolicyResponse, kind: :request},
      {name: :delete_regex_pattern_set, input: DeleteRegexPatternSetRequest, output: DeleteRegexPatternSetResponse, kind: :request},
      {name: :delete_rule_group, input: DeleteRuleGroupRequest, output: DeleteRuleGroupResponse, kind: :request},
      {name: :delete_web_acl, input: DeleteWebACLRequest, output: DeleteWebACLResponse, kind: :request},
      {name: :describe_all_managed_products, input: DescribeAllManagedProductsRequest, output: DescribeAllManagedProductsResponse, kind: :request},
      {name: :describe_managed_products_by_vendor, input: DescribeManagedProductsByVendorRequest, output: DescribeManagedProductsByVendorResponse, kind: :request},
      {name: :describe_managed_rule_group, input: DescribeManagedRuleGroupRequest, output: DescribeManagedRuleGroupResponse, kind: :request},
      {name: :disassociate_web_acl, input: DisassociateWebACLRequest, output: DisassociateWebACLResponse, kind: :request},
      {name: :generate_mobile_sdk_release_url, input: GenerateMobileSdkReleaseUrlRequest, output: GenerateMobileSdkReleaseUrlResponse, kind: :request},
      {name: :get_decrypted_api_key, input: GetDecryptedAPIKeyRequest, output: GetDecryptedAPIKeyResponse, kind: :request},
      {name: :get_event, input: GetEventRequest, output: GetEventResponse, kind: :request},
      {name: :get_event_actor, input: GetEventActorRequest, output: GetEventActorResponse, kind: :request},
      {name: :get_ip_set, input: GetIPSetRequest, output: GetIPSetResponse, kind: :request},
      {name: :get_logging_configuration, input: GetLoggingConfigurationRequest, output: GetLoggingConfigurationResponse, kind: :request},
      {name: :get_managed_rule_set, input: GetManagedRuleSetRequest, output: GetManagedRuleSetResponse, kind: :request},
      {name: :get_mobile_sdk_release, input: GetMobileSdkReleaseRequest, output: GetMobileSdkReleaseResponse, kind: :request},
      {name: :get_permission_policy, input: GetPermissionPolicyRequest, output: GetPermissionPolicyResponse, kind: :request},
      {name: :get_rate_based_statement_managed_keys, input: GetRateBasedStatementManagedKeysRequest, output: GetRateBasedStatementManagedKeysResponse, kind: :request},
      {name: :get_regex_pattern_set, input: GetRegexPatternSetRequest, output: GetRegexPatternSetResponse, kind: :request},
      {name: :get_revenue_statistics, input: GetRevenueStatisticsRequest, output: GetRevenueStatisticsResponse, kind: :request},
      {name: :get_revenue_statistics_summary, input: GetRevenueStatisticsSummaryRequest, output: GetRevenueStatisticsSummaryResponse, kind: :request},
      {name: :get_revenue_statistics_time_series, input: GetRevenueStatisticsTimeSeriesRequest, output: GetRevenueStatisticsTimeSeriesResponse, kind: :request},
      {name: :get_rule_group, input: GetRuleGroupRequest, output: GetRuleGroupResponse, kind: :request},
      {name: :get_sampled_requests, input: GetSampledRequestsRequest, output: GetSampledRequestsResponse, kind: :request},
      {name: :get_top_path_statistics_by_traffic, input: GetTopPathStatisticsByTrafficRequest, output: GetTopPathStatisticsByTrafficResponse, kind: :request},
      {name: :get_web_acl, input: GetWebACLRequest, output: GetWebACLResponse, kind: :request},
      {name: :get_web_acl_for_resource, input: GetWebACLForResourceRequest, output: GetWebACLForResourceResponse, kind: :request},
      {name: :list_api_keys, input: ListAPIKeysRequest, output: ListAPIKeysResponse, kind: :request},
      {name: :list_available_managed_rule_groups, input: ListAvailableManagedRuleGroupsRequest, output: ListAvailableManagedRuleGroupsResponse, kind: :request},
      {name: :list_available_managed_rule_group_versions, input: ListAvailableManagedRuleGroupVersionsRequest, output: ListAvailableManagedRuleGroupVersionsResponse, kind: :request},
      {name: :list_event_actors, input: ListEventActorsRequest, output: ListEventActorsResponse, kind: :request},
      {name: :list_events, input: ListEventsRequest, output: ListEventsResponse, kind: :request},
      {name: :list_events_by_web_acl, input: ListEventsByWebACLRequest, output: ListEventsByWebACLResponse, kind: :request},
      {name: :list_ip_sets, input: ListIPSetsRequest, output: ListIPSetsResponse, kind: :request},
      {name: :list_logging_configurations, input: ListLoggingConfigurationsRequest, output: ListLoggingConfigurationsResponse, kind: :request},
      {name: :list_managed_rule_sets, input: ListManagedRuleSetsRequest, output: ListManagedRuleSetsResponse, kind: :request},
      {name: :list_mobile_sdk_releases, input: ListMobileSdkReleasesRequest, output: ListMobileSdkReleasesResponse, kind: :request},
      {name: :list_regex_pattern_sets, input: ListRegexPatternSetsRequest, output: ListRegexPatternSetsResponse, kind: :request},
      {name: :list_resources_for_web_acl, input: ListResourcesForWebACLRequest, output: ListResourcesForWebACLResponse, kind: :request},
      {name: :list_rule_groups, input: ListRuleGroupsRequest, output: ListRuleGroupsResponse, kind: :request},
      {name: :list_settlement_records, input: ListSettlementRecordsRequest, output: ListSettlementRecordsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_web_ac_ls, input: ListWebACLsRequest, output: ListWebACLsResponse, kind: :request},
      {name: :put_logging_configuration, input: PutLoggingConfigurationRequest, output: PutLoggingConfigurationResponse, kind: :request},
      {name: :put_managed_rule_set_versions, input: PutManagedRuleSetVersionsRequest, output: PutManagedRuleSetVersionsResponse, kind: :request},
      {name: :put_permission_policy, input: PutPermissionPolicyRequest, output: PutPermissionPolicyResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_ip_set, input: UpdateIPSetRequest, output: UpdateIPSetResponse, kind: :request},
      {name: :update_managed_rule_set_version_expiry_date, input: UpdateManagedRuleSetVersionExpiryDateRequest, output: UpdateManagedRuleSetVersionExpiryDateResponse, kind: :request},
      {name: :update_regex_pattern_set, input: UpdateRegexPatternSetRequest, output: UpdateRegexPatternSetResponse, kind: :request},
      {name: :update_rule_group, input: UpdateRuleGroupRequest, output: UpdateRuleGroupResponse, kind: :request},
      {name: :update_web_acl, input: UpdateWebACLRequest, output: UpdateWebACLResponse, kind: :request},
    }
  end
end
