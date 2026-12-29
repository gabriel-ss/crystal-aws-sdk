require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::WAFV2
  # Information for a single API key.
  #
  # API keys are required for the integration of the CAPTCHA API in your
  # JavaScript client applications. The API lets you customize the placement
  # and characteristics of the CAPTCHA puzzle for your end users. For more
  # information about the CAPTCHA JavaScript integration, see [WAF client
  # application
  # integration](https://docs.aws.amazon.com/waf/latest/developerguide/waf-application-integration.html)
  # in the *WAF Developer Guide*.
  class APIKeySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token domains that are defined in this API key.
    member token_domains : ::Array(::String), "TokenDomains"

    # The generated, encrypted API key. You can copy this for use in your
    # JavaScript CAPTCHA integration.
    member api_key : ::String, "APIKey"

    # The date and time that the key was created.
    member creation_timestamp : ::Time, "CreationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Internal value used by WAF to manage the key.
    member version : ::Int32, "Version", default: 0

    define_shape_methods
  end

  # Details for your use of the account creation fraud prevention managed
  # rule group, `AWSManagedRulesACFPRuleSet`. This configuration is used in
  # `ManagedRuleGroupConfig`.
  #
  # For additional information about this and the other intelligent threat
  # mitigation rule groups, see [Intelligent threat mitigation in
  # WAF](https://docs.aws.amazon.com/waf/latest/developerguide/waf-managed-protections)
  # and [Amazon Web Services Managed Rules rule groups
  # list](https://docs.aws.amazon.com/waf/latest/developerguide/aws-managed-rule-groups-list)
  # in the *WAF Developer Guide*.
  class AWSManagedRulesACFPRuleSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path of the account creation endpoint for your application. This
    # is the page on your website that accepts the completed registration
    # form for a new user. This page must accept `POST` requests.
    #
    # For example, for the URL `https://example.com/web/newaccount`, you
    # would provide 	the path `/web/newaccount`. Account creation page paths
    # that 	start with the path that you provide are considered a match. For
    # example 	`/web/newaccount` matches the account creation paths
    # 		`/web/newaccount`, `/web/newaccount/`, 		`/web/newaccountPage`, and
    # 		`/web/newaccount/thisPage`, but doesn't match the path
    # 		`/home/web/newaccount` or 		`/website/newaccount`.
    member creation_path : ::String, "CreationPath", required: true

    # **Required.**
    # The path of the account registration endpoint for your application.
    # This is the page on your website that presents the registration form
    # to new users.
    #
    # **Note:**
    #
    # This page must accept `GET` text/html requests.
    #
    # For example, for the URL `https://example.com/web/registration`, you
    # would provide 	the path `/web/registration`. Registration page paths
    # that 	start with the path that you provide are considered a match. For
    # example 	 `/web/registration` matches the registration paths
    # `/web/registration`, `/web/registration/`, 	 `/web/registrationPage`,
    # and 	 `/web/registration/thisPage`, but doesn't match the path
    # `/home/web/registration` or 	 `/website/registration`.
    member registration_page_path : ::String, "RegistrationPagePath", required: true

    # **Required.**
    # The criteria for inspecting account creation requests, used by the
    # ACFP rule group to validate and track account creation attempts.
    member request_inspection : AWS::WAFV2::RequestInspectionACFP, "RequestInspection", required: true

    # The criteria for inspecting responses to account creation requests,
    # used by the ACFP rule group to track account creation success rates.
    #
    # **Note:**
    #
    # Response inspection is available only in web ACLs that protect Amazon
    # CloudFront distributions.
    #
    # The ACFP rule group evaluates the responses that your protected
    # resources send back to client account creation attempts, keeping count
    # of successful and failed attempts from each IP address and client
    # session. Using this information, the rule group labels and mitigates
    # requests from client sessions and IP addresses that have had too many
    # successful account creation attempts in a short amount of time.
    member response_inspection : AWS::WAFV2::ResponseInspection, "ResponseInspection"

    # Allow the use of regular expressions in the registration page path and
    # the account creation path.
    member enable_regex_in_path : ::Bool, "EnableRegexInPath", default: false

    define_shape_methods
  end

  # Configures the use of the AI security managed rule group,
  # `AWSManagedRulesAISecurityRuleSet`. This configuration is used in
  # `ManagedRuleGroupConfig`.
  #
  # The rule group always runs its own inspections. The configuration that
  # you provide here determines whether the rule group also uses Amazon
  # Bedrock Guardrails to inspect web requests, or web requests and
  # responses.
  #
  # Use of this rule group is not supported in Firewall Manager.
  class AWSManagedRulesAISecurityRuleSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether and how the rule group uses Amazon Bedrock
    # Guardrails.
    member bedrock_guardrails : AWS::WAFV2::BedrockGuardrails, "BedrockGuardrails", required: true

    define_shape_methods
  end

  # Details for your use of the account takeover prevention managed rule
  # group, `AWSManagedRulesATPRuleSet`. This configuration is used in
  # `ManagedRuleGroupConfig`.
  #
  # For additional information about this and the other intelligent threat
  # mitigation rule groups, see [Intelligent threat mitigation in
  # WAF](https://docs.aws.amazon.com/waf/latest/developerguide/waf-managed-protections)
  # and [Amazon Web Services Managed Rules rule groups
  # list](https://docs.aws.amazon.com/waf/latest/developerguide/aws-managed-rule-groups-list)
  # in the *WAF Developer Guide*.
  class AWSManagedRulesATPRuleSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path of the login endpoint for your application. For example, for
    # the URL `https://example.com/web/login`, you would provide the path
    # `/web/login`. Login paths that start with the path that you provide
    # are considered a match. For example `/web/login` matches the login
    # paths `/web/login`, `/web/login/`, `/web/loginPage`, and
    # `/web/login/thisPage`, but doesn't match the login path
    # `/home/web/login` or `/website/login`.
    #
    # The rule group inspects only HTTP `POST` requests to your specified
    # login endpoint.
    member login_path : ::String, "LoginPath", required: true

    # The criteria for inspecting login requests, used by the ATP rule group
    # to validate credentials usage.
    member request_inspection : AWS::WAFV2::RequestInspection, "RequestInspection"

    # The criteria for inspecting responses to login requests, used by the
    # ATP rule group to track login failure rates.
    #
    # **Note:**
    #
    # Response inspection is available only in web ACLs that protect Amazon
    # CloudFront distributions.
    #
    # The ATP rule group evaluates the responses that your protected
    # resources send back to client login attempts, keeping count of
    # successful and failed attempts for each IP address and client session.
    # Using this information, the rule group labels and mitigates requests
    # from client sessions and IP addresses that have had too many failed
    # login attempts in a short amount of time.
    member response_inspection : AWS::WAFV2::ResponseInspection, "ResponseInspection"

    # Allow the use of regular expressions in the login page path.
    member enable_regex_in_path : ::Bool, "EnableRegexInPath", default: false

    define_shape_methods
  end

  # Configures the use of the anti-DDoS managed rule group,
  # `AWSManagedRulesAntiDDoSRuleSet`. This configuration is used in
  # `ManagedRuleGroupConfig`.
  #
  # The configuration that you provide here determines whether and how the
  # rules in the rule group are used.
  #
  # For additional information about this and the other intelligent threat
  # mitigation rule groups, see [Intelligent threat mitigation in
  # WAF](https://docs.aws.amazon.com/waf/latest/developerguide/waf-managed-protections)
  # and [Amazon Web Services Managed Rules rule groups
  # list](https://docs.aws.amazon.com/waf/latest/developerguide/aws-managed-rule-groups-list)
  # in the *WAF Developer Guide*.
  class AWSManagedRulesAntiDDoSRuleSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Configures the request handling that's applied by the managed rule
    # group rules `ChallengeAllDuringEvent` and `ChallengeDDoSRequests`
    # during a distributed denial of service (DDoS) attack.
    member client_side_action_config : AWS::WAFV2::ClientSideActionConfig, "ClientSideActionConfig", required: true

    # The sensitivity that the rule group rule `DDoSRequests` uses when
    # matching against the DDoS suspicion labeling on a request. The managed
    # rule group adds the labeling during DDoS events, before the
    # `DDoSRequests` rule runs.
    #
    # The higher the sensitivity, the more levels of labeling that the rule
    # matches:
    #
    # - Low sensitivity is less sensitive, causing the rule to match only on
    #   the most likely participants in an attack, which are the requests
    #   with the high suspicion label
    #   `awswaf:managed:aws:anti-ddos:high-suspicion-ddos-request`.
    # - Medium sensitivity causes the rule to match on the medium and high
    #   suspicion labels.
    # - High sensitivity causes the rule to match on all of the suspicion
    #   labels: low, medium, and high.
    #
    # Default: `LOW`
    member sensitivity_to_block : (AWS::WAFV2::SensitivityToAct | ::String), "SensitivityToBlock", converter: AWS::WAFV2::Converters::SensitivityToAct

    define_shape_methods
  end

  # Details for your use of the Bot Control managed rule group,
  # `AWSManagedRulesBotControlRuleSet`. This configuration is used in
  # `ManagedRuleGroupConfig`.
  #
  # For additional information about this and the other intelligent threat
  # mitigation rule groups, see [Intelligent threat mitigation in
  # WAF](https://docs.aws.amazon.com/waf/latest/developerguide/waf-managed-protections)
  # and [Amazon Web Services Managed Rules rule groups
  # list](https://docs.aws.amazon.com/waf/latest/developerguide/aws-managed-rule-groups-list)
  # in the *WAF Developer Guide*.
  class AWSManagedRulesBotControlRuleSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The inspection level to use for the Bot Control rule group. The common
    # level is the least expensive. The targeted level includes all common
    # level rules and adds rules with more advanced inspection criteria. For
    # details, see [WAF Bot Control rule
    # group](https://docs.aws.amazon.com/waf/latest/developerguide/aws-managed-rule-groups-bot.html)
    # in the *WAF Developer Guide*.
    member inspection_level : (AWS::WAFV2::InspectionLevel | ::String), "InspectionLevel", converter: AWS::WAFV2::Converters::InspectionLevel, required: true

    # Applies only to the targeted inspection level.
    #
    # Determines whether to use machine learning (ML) to analyze your web
    # traffic for bot-related activity. Machine learning is required for the
    # Bot Control rules `TGT_ML_CoordinatedActivityLow` and
    # `TGT_ML_CoordinatedActivityMedium`, which inspect for anomalous
    # behavior that might indicate distributed, coordinated bot activity.
    #
    # For more information about this choice, see the listing for these
    # rules in the table at [Bot Control rules
    # listing](https://docs.aws.amazon.com/waf/latest/developerguide/aws-managed-rule-groups-bot.html#aws-managed-rule-groups-bot-rules)
    # in the *WAF Developer Guide*.
    #
    # Default: `TRUE`
    member enable_machine_learning : ::Bool, "EnableMachineLearning", default: true

    define_shape_methods
  end

  # A single action condition for a Condition in a logging filter.
  class ActionCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The action setting that a log record must contain in order to meet the
    # condition. This is the action that WAF applied to the web request.
    #
    # For rule groups, this is either the configured rule action setting, or
    # if you've applied a rule action override to the rule, it's the
    # override action. The value `EXCLUDED_AS_COUNT` matches on excluded
    # rules and also on rules that have a rule action override of Count.
    member action : (AWS::WAFV2::ActionValue | ::String), "Action", converter: AWS::WAFV2::Converters::ActionValue, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::ActionValue, ActionValue,
    {Allow, "ALLOW", ""},
    {Block, "BLOCK", ""},
    {Count, "COUNT", ""},
    {Captcha, "CAPTCHA", ""},
    {Challenge, "CHALLENGE", ""},
    {Monetize, "MONETIZE", ""},
    {ExcludedAsCount, "EXCLUDED_AS_COUNT", ""},
  )

  # The name of a field in the request payload that contains part or all of
  # your customer's primary physical address.
  #
  # This data type is used in the `RequestInspectionACFP` data type.
  class AddressField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of a single primary address field.
    #
    # How you specify the address fields depends on the request inspection
    # payload type.
    #
    # - For JSON payloads, specify the field identifiers in JSON pointer
    #   syntax. For information about the JSON Pointer syntax, see the
    #   Internet Engineering Task Force (IETF) documentation [JavaScript
    #   Object Notation (JSON)
    #   Pointer](https://tools.ietf.org/html/rfc6901). For example, for the
    #   JSON payload `{ "form": { "primaryaddressline1": "THE_ADDRESS1",
    #   "primaryaddressline2": "THE_ADDRESS2", "primaryaddressline3":
    #   "THE_ADDRESS3" } }`, the address field idenfiers are
    #   `/form/primaryaddressline1`, `/form/primaryaddressline2`, and
    #   `/form/primaryaddressline3`.
    # - For form encoded payload types, use the HTML form names. For
    #   example, for an HTML form with input elements named
    #   `primaryaddressline1`, `primaryaddressline2`, and
    #   `primaryaddressline3`, the address fields identifiers are
    #   `primaryaddressline1`, `primaryaddressline2`, and
    #   `primaryaddressline3`.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  # Inspect all of the elements that WAF has parsed and extracted from the
  # web request component that you've identified in your FieldToMatch
  # specifications.
  #
  # This is used in the FieldToMatch specification for some web request
  # component types.
  #
  # JSON specification: `"All": {}`
  class All
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Inspect all query arguments of the web request.
  #
  # This is used in the FieldToMatch specification for some web request
  # component types.
  #
  # JSON specification: `"AllQueryArguments": {}`
  class AllQueryArguments
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Specifies that WAF should allow the request and optionally defines
  # additional custom handling for the request.
  #
  # This is used in the context of other settings, for example to specify
  # values for RuleAction and web ACL DefaultAction.
  class AllowAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Defines custom handling for the web request.
    #
    # For information about customizing web requests and responses, see
    # [Customizing web requests and responses in
    # WAF](https://docs.aws.amazon.com/waf/latest/developerguide/waf-custom-request-response.html)
    # in the *WAF Developer Guide*.
    member custom_request_handling : AWS::WAFV2::CustomRequestHandling, "CustomRequestHandling"

    define_shape_methods
  end

  # Specifies the security analytics configuration for the web ACL. Security
  # analytics shows the web ACL's request log data from multiple Amazon Web
  # Services Regions in a single dashboard in the WAF console.
  #
  # When you enable security analytics, you authorize Amazon Web Services to
  # transfer and store full request logs outside the Amazon Web Services
  # Region where the web ACL is hosted. For regional web ACLs, security
  # analytics is disabled by default when you omit this configuration. For
  # web ACLs that protect CloudFront distributions (global web ACLs),
  # security analytics is enabled by default. For more information, see
  # [Enabling security analytics for a protection pack (web
  # ACL)](https://docs.aws.amazon.com/waf/latest/developerguide/web-acl-security-analytics-enabling.html)
  # in the *WAF Developer Guide*.
  class AnalyticsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The security analytics mode for the web ACL. Valid values:
    #
    # - `CROSS_REGION` - Enables security analytics. WAF transfers and
    #   stores the web ACL's request logs outside the Amazon Web Services
    #   Region where the web ACL is hosted, for aggregation and processing.
    # - `DISABLED` - Disables security analytics. WAF stops transferring the
    #   web ACL's request logs.
    member mode : (AWS::WAFV2::AnalyticsMode | ::String), "Mode", converter: AWS::WAFV2::Converters::AnalyticsMode, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::AnalyticsMode, AnalyticsMode,
    {CrossRegion, "CROSS_REGION", ""},
    {Disabled, "DISABLED", ""},
  )

  # A logical rule statement used to combine other rule statements with AND
  # logic. You provide more than one Statement within the `AndStatement`.
  class AndStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The statements to combine with AND logic. You can use any statements
    # that can be nested.
    member statements : ::Array(AWS::WAFV2::Statement), "Statements", required: true

    define_shape_methods
  end

  # An API endpoint pattern that an API security event involves.
  class ApiPattern
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The HTTP method of the API pattern. For example, `GET` or `POST`.
    member method : ::String, "Method"

    # The normalized URI path of the API pattern. Templated path segments
    # are shown in braces. For example, `/api/v1/accounts/{id}`.
    member path_pattern : ::String, "PathPattern"

    # The port of the API pattern. For example, `443`.
    member port : ::Int32, "Port", default: 0

    # The domains that the API pattern was observed on. For example,
    # `api.example.com`.
    member domains : ::Array(::String), "Domains"

    define_shape_methods
  end

  # An API pattern to filter events by, used in ListEvents and
  # ListEventsByWebACL.
  class ApiPatternFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The HTTP method that you want the filter to match. For example, `GET`
    # or `POST`.
    member method : ::String, "Method"

    # The normalized URI path that you want the filter to match. For
    # example, `/api/v1/accounts/{id}`.
    member path_pattern : ::String, "PathPattern"

    # The port that you want the filter to match. For example, `443`.
    member port : ::Int32, "Port", default: 0

    # The domains that you want the filter to match. You can specify up to
    # 10 domains.
    member domains : ::Array(::String), "Domains"

    define_shape_methods
  end

  # The API security details of an event.
  class ApiSecurityEventDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The fully qualified name of the label that WAF assigned to the event.
    # For example,
    # `awswaf:managed:aws:api-security:credential-stuffing-high`.
    member label : ::String, "Label"

    # The API security threat category of the event. For example,
    # `API2:2023`.
    member category : ::String, "Category"

    # The confidence level of the event detection: `LOW`, `MEDIUM`, or
    # `HIGH`.
    member confidence : (AWS::WAFV2::Confidence | ::String), "Confidence", converter: AWS::WAFV2::Converters::Confidence

    # The API patterns that the event involves. The list contains up to 20
    # API patterns.
    member api_patterns : ::Array(AWS::WAFV2::ApiPattern), "ApiPatterns"

    # The event actors that are associated with the event. The list contains
    # up to 20 event actors. To retrieve the details of an event actor,
    # provide its `EventActorId` to GetEventActor.
    member event_actors : ::Array(AWS::WAFV2::EventActorReference), "EventActors"

    # The changes to the event's label, confidence, and API patterns over
    # time, ordered from oldest to newest. The list contains up to 32
    # entries.
    #
    # For ListEvents and ListEventsByWebACL, this is returned only if you
    # specify `TIMELINE` in the request `Include` setting.
    member timeline : ::Array(AWS::WAFV2::EventTimelineEntry), "Timeline"

    define_shape_methods
  end

  # Application details defined during the web ACL creation process.
  # Application attributes help WAF give recommendations for protection
  # packs.
  class ApplicationAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the attribute name.
    member name : ::String, "Name"

    # Specifies the attribute value.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  # A list of `ApplicationAttribute`s that contains information about the
  # application.
  class ApplicationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains the attribute name and a list of values for that attribute.
    member attributes : ::Array(AWS::WAFV2::ApplicationAttribute), "Attributes"

    define_shape_methods
  end

  # A rule statement that inspects web traffic based on the Autonomous
  # System Number (ASN) associated with the request's IP address.
  #
  # For additional details, see [ASN match rule
  # statement](https://docs.aws.amazon.com/waf/latest/developerguide/waf-rule-statement-type-asn-match.html)
  # in the [WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  class AsnMatchStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains one or more Autonomous System Numbers (ASNs). ASNs are unique
    # identifiers assigned to large internet networks managed by
    # organizations such as internet service providers, enterprises,
    # universities, or government agencies.
    member asn_list : ::Array(::Int64), "AsnList", required: true

    # The configuration for inspecting IP addresses to match against an ASN
    # in an HTTP header that you specify, instead of using the IP address
    # that's reported by the web request origin. Commonly, this is the
    # X-Forwarded-For (XFF) header, but you can specify any header name.
    member forwarded_ip_config : AWS::WAFV2::ForwardedIPConfig, "ForwardedIPConfig"

    define_shape_methods
  end

  class AssociateWebACLRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the web ACL that you want to
    # associate with the resource.
    member web_acl_arn : ::String, "WebACLArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to associate with the
    # web ACL.
    #
    # The ARN must be in one of the following formats:
    #
    # - For an Application Load Balancer:
    #   `arn:partition:elasticloadbalancing:region:account-id:loadbalancer/app/load-balancer-name/load-balancer-id`
    # - For an Elastic Load Balancing for Envoy proxy:
    #   `arn:partition:elasticloadbalancing:region:account-id:proxy/proxy-name:proxy-id`
    # - For an Amazon API Gateway REST API:
    #   `arn:partition:apigateway:region::/restapis/api-id/stages/stage-name`
    # - For an AppSync GraphQL API:
    #   `arn:partition:appsync:region:account-id:apis/GraphQLApiId`
    # - For an Amazon Cognito user pool:
    #   `arn:partition:cognito-idp:region:account-id:userpool/user-pool-id`
    # - For an App Runner service:
    #   `arn:partition:apprunner:region:account-id:service/apprunner-service-name/apprunner-service-id`
    # - For an Amazon Web Services Verified Access instance:
    #   `arn:partition:ec2:region:account-id:verified-access-instance/instance-id`
    # - For an Amplify application:
    #   `arn:partition:amplify:region:account-id:apps/app-id`
    # - For an Amazon Web Services Amplify Gen 3 application:
    #   `arn:partition:amplifygen3:region:account-id:app/app-name`
    # - For an Amazon Bedrock AgentCore Gateway:
    #   `arn:partition:bedrock-agentcore:region:account-id:gateway/gateway-id`
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class AssociateWebACLResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::AssociatedResourceType, AssociatedResourceType,
    {Cloudfront, "CLOUDFRONT", ""},
    {ApiGateway, "API_GATEWAY", ""},
    {CognitoUserPool, "COGNITO_USER_POOL", ""},
    {AppRunnerService, "APP_RUNNER_SERVICE", ""},
    {VerifiedAccessInstance, "VERIFIED_ACCESS_INSTANCE", ""},
    {ElbProxy, "ELB_PROXY", ""},
    {AgentcoreGateway, "AGENTCORE_GATEWAY", ""},
    {ApplicationLoadBalancer, "APPLICATION_LOAD_BALANCER", ""},
  )

  # Specifies custom configurations for the associations between the web ACL
  # and protected resources.
  #
  # Use this to customize the maximum size of the request body that your
  # protected resources forward to WAF for inspection. You can customize
  # this setting for Application Load Balancer, CloudFront, API Gateway,
  # Amazon Cognito, App Runner, Verified Access, or Elastic Load Balancing
  # for Envoy resources. The default setting is 8 KB (8,192 bytes) for
  # Application Load Balancer and 16 KB (16,384 bytes) for the other
  # resource types.
  #
  # **Note:**
  #
  # You are charged additional fees when your protected resources forward
  # body sizes that are larger than the default. For more information, see
  # [WAF Pricing](http://aws.amazon.com/waf/pricing/).
  #
  # For AppSync, the limit is fixed at 8 KB (8,192 bytes).
  #
  # You can also use this to have your CloudFront distributions insert the
  # WAF challenge JavaScript SDK into the HTML responses that they return.
  # For more information, see the `ChallengeJavascriptSdkInjection` setting.
  class AssociationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Customizes the maximum size of the request body that your protected
    # Application Load Balancer, CloudFront, API Gateway, Amazon Cognito,
    # App Runner, Verified Access, and Elastic Load Balancing for Envoy
    # resources forward to WAF for inspection. The default size is 8 KB
    # (8,192 bytes) for Application Load Balancer and 16 KB (16,384 bytes)
    # for the other resource types. You can change the setting for any of
    # the available resource types.
    #
    # **Note:**
    #
    # You are charged additional fees when your protected resources forward
    # body sizes that are larger than the default. For more information, see
    # [WAF Pricing](http://aws.amazon.com/waf/pricing/).
    #
    # Example JSON: `{ "API_GATEWAY": "KB_48", "APP_RUNNER_SERVICE":
    # "KB_32", "APPLICATION_LOAD_BALANCER": "KB_16" }`
    #
    # For AppSync, the limit is fixed at 8 KB (8,192 bytes).
    member request_body : ::Hash((AWS::WAFV2::AssociatedResourceType | ::String), AWS::WAFV2::RequestBodyAssociatedResourceTypeConfig), "RequestBody", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::WAFV2::AssociatedResourceType, AWS::JSON::IdentityConverter(AWS::WAFV2::RequestBodyAssociatedResourceTypeConfig))

    # Specifies the CloudFront distributions that insert the WAF challenge
    # JavaScript SDK into the HTML responses that they return. When you
    # enable this setting for a distribution, you do not add the SDK to your
    # web pages yourself.
    #
    # You can configure this setting only for CloudFront distributions,
    # using the `CLOUDFRONT` map key. WAF rejects any other resource type,
    # and the setting is not available for regional resources. To configure
    # it, use the CloudFront scope.
    #
    # Your web ACL must also contain at least one of the following
    # qualifying managed rule groups. WAF Bot Control qualifies only at the
    # `TARGETED` inspection level, not at `COMMON`:
    #
    # - The WAF Bot Control managed rule group
    #   `AWSManagedRulesBotControlRuleSet`, with the inspection level set to
    #   `TARGETED`.
    # - The WAF Fraud Control account takeover prevention (ATP) managed rule
    #   group `AWSManagedRulesATPRuleSet`.
    # - The WAF Fraud Control account creation fraud prevention (ACFP)
    #   managed rule group `AWSManagedRulesACFPRuleSet`.
    #
    # If you remove the last qualifying managed rule group from the web ACL,
    # or lower the WAF Bot Control inspection level from `TARGETED` to
    # `COMMON`, you must remove this setting in the same update. Otherwise,
    # WAF rejects the update.
    #
    # Example JSON: `{ "CLOUDFRONT": {} }`
    #
    # If you omit this setting, CloudFront does not insert the SDK. When you
    # omit it from a web ACL that previously used it, cached HTML that
    # already contains the SDK is still served until it expires, or until
    # you invalidate the cache for that distribution. For more information,
    # see [Automatic SDK integration for CloudFront
    # distributions](https://docs.aws.amazon.com/waf/latest/developerguide/waf-challenge-javascript-sdk-injection.html)
    # in the *WAF Developer Guide*.
    member challenge_javascript_sdk_injection : ::Hash((AWS::WAFV2::AssociatedResourceType | ::String), AWS::WAFV2::ChallengeJavascriptSdkInjectionConfig), "ChallengeJavascriptSdkInjection", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::WAFV2::AssociatedResourceType, AWS::JSON::IdentityConverter(AWS::WAFV2::ChallengeJavascriptSdkInjectionConfig))

    define_shape_methods
  end

  # Specifies whether the AI security managed rule group,
  # `AWSManagedRulesAISecurityRuleSet`, uses Amazon Bedrock Guardrails to
  # inspect web requests, or web requests and responses.
  #
  # Specify exactly one of the following settings: `Disable`,
  # `ProtectRequestOnly`, or `ProtectRequestAndResponse`.
  class BedrockGuardrails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Turns off the use of Amazon Bedrock Guardrails. The rule group
    # continues to run its own inspections.
    #
    # JSON specification: `"Disable": {}`
    member disable : AWS::WAFV2::DisableBedrockGuardrails, "Disable"

    # Uses Amazon Bedrock Guardrails to inspect web requests.
    member protect_request_only : AWS::WAFV2::BedrockGuardrailsRequestOnly, "ProtectRequestOnly"

    # Uses Amazon Bedrock Guardrails to inspect web requests and the
    # responses to them.
    member protect_request_and_response : AWS::WAFV2::BedrockGuardrailsRequestAndResponse, "ProtectRequestAndResponse"

    define_shape_methods
  end

  # Configures the AI security managed rule group to use Amazon Bedrock
  # Guardrails to inspect web requests and the responses to them.
  #
  # This is used in the `BedrockGuardrails` setting of
  # `AWSManagedRulesAISecurityRuleSet`.
  class BedrockGuardrailsRequestAndResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that WAF uses to call
    # Amazon Bedrock Guardrails for the rule group. The role must be in the
    # same Amazon Web Services account as the web ACL.
    #
    # To specify the role, you must have permission to call `iam:PassRole`
    # on it, to pass it to the WAF service principal `wafv2.amazonaws.com`.
    member role_arn : ::String, "RoleArn", required: true

    define_shape_methods
  end

  # Configures the AI security managed rule group to use Amazon Bedrock
  # Guardrails to inspect web requests.
  #
  # This is used in the `BedrockGuardrails` setting of
  # `AWSManagedRulesAISecurityRuleSet`.
  class BedrockGuardrailsRequestOnly
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that WAF uses to call
    # Amazon Bedrock Guardrails for the rule group. The role must be in the
    # same Amazon Web Services account as the web ACL.
    #
    # To specify the role, you must have permission to call `iam:PassRole`
    # on it, to pass it to the WAF service principal `wafv2.amazonaws.com`.
    member role_arn : ::String, "RoleArn", required: true

    define_shape_methods
  end

  # Specifies that WAF should block the request and optionally defines
  # additional custom handling for the response to the web request.
  #
  # This is used in the context of other settings, for example to specify
  # values for RuleAction and web ACL DefaultAction.
  class BlockAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Defines a custom response for the web request.
    #
    # For information about customizing web requests and responses, see
    # [Customizing web requests and responses in
    # WAF](https://docs.aws.amazon.com/waf/latest/developerguide/waf-custom-request-response.html)
    # in the *WAF Developer Guide*.
    member custom_response : AWS::WAFV2::CustomResponse, "CustomResponse"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::BlockchainChain, BlockchainChain,
    {Base, "BASE", ""},
    {Solana, "SOLANA", ""},
    {BaseSepolia, "BASE_SEPOLIA", ""},
    {SolanaDevnet, "SOLANA_DEVNET", ""},
  )

  # Inspect the body of the web request. The body immediately follows the
  # request headers.
  #
  # This is used to indicate the web request component to inspect, in the
  # FieldToMatch specification.
  class Body
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # What WAF should do if the body is larger than WAF can inspect.
    #
    # WAF does not support inspecting the entire contents of the web request
    # body if the body exceeds the limit for the resource type. When a web
    # request body is larger than the limit, the underlying host service
    # only forwards the contents that are within the limit to WAF for
    # inspection.
    #
    # - For AppSync, the limit is fixed at 8 KB (8,192 bytes).
    # - For Application Load Balancer, the default limit is 8 KB (8,192
    #   bytes), and you can change the limit in the web ACL
    #   `AssociationConfig`.
    # - For CloudFront, API Gateway, Amazon Cognito, App Runner, Verified
    #   Access, and Elastic Load Balancing for Envoy, the default limit is
    #   16 KB (16,384 bytes), and you can increase the limit for each
    #   resource type in the web ACL `AssociationConfig`, for additional
    #   processing fees.
    # - For Amplify, use the CloudFront limit.
    #
    # The options for oversize handling are the following:
    #
    # - `CONTINUE` - Inspect the available body contents normally, according
    #   to the rule inspection criteria.
    # - `MATCH` - Treat the web request as matching the rule statement. WAF
    #   applies the rule action to the request.
    # - `NO_MATCH` - Treat the web request as not matching the rule
    #   statement.
    #
    # You can combine the `MATCH` or `NO_MATCH` settings for oversize
    # handling with your rule and web ACL action settings, so that you block
    # any request whose body is over the limit.
    #
    # Default: `CONTINUE`
    member oversize_handling : (AWS::WAFV2::OversizeHandling | ::String), "OversizeHandling", converter: AWS::WAFV2::Converters::OversizeHandling

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::BodyParsingFallbackBehavior, BodyParsingFallbackBehavior,
    {Match, "MATCH", ""},
    {NoMatch, "NO_MATCH", ""},
    {EvaluateAsString, "EVALUATE_AS_STRING", ""},
  )

  # Statistics about a specific bot's traffic to a path, including the bot
  # name, request count, and percentage of traffic.
  class BotStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the bot. For example, `gptbot` or `googlebot`.
    member bot_name : ::String, "BotName", required: true

    # **Required.**
    # The number of requests from this bot to the associated path within the
    # specified time window.
    member request_count : ::Int64, "RequestCount", default: 0_i64, required: true

    # **Required.**
    # The percentage of total requests to the associated path that came from
    # this bot.
    member percentage : ::Float64, "Percentage", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # A rule statement that defines a string match search for WAF to apply to
  # web requests. The byte match statement provides the bytes to search for,
  # the location in requests that you want WAF to search, and other
  # settings. The bytes to search for are typically a string that
  # corresponds with ASCII characters. In the WAF console and the developer
  # guide, this is called a string match statement.
  class ByteMatchStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A string value that you want WAF to search for. WAF searches only in
    # the part of web requests that you designate for inspection in
    # FieldToMatch. The maximum length of the value is 200 bytes.
    #
    # Valid values depend on the component that you specify for inspection
    # in `FieldToMatch`:
    #
    # - `Method`: The HTTP method that you want WAF to search for. This
    #   indicates the type of operation specified in the request.
    # - `UriPath`: The value that you want WAF to search for in the URI
    #   path, for example, `/images/daily-ad.jpg`.
    # - `JA3Fingerprint`: Available for use with Amazon CloudFront
    #   distributions, Application Load Balancers, and Elastic Load
    #   Balancing for Envoy proxies. Match against the request's JA3
    #   fingerprint. The JA3 fingerprint is a 32-character hash derived from
    #   the TLS Client Hello of an incoming request. This fingerprint serves
    #   as a unique identifier for the client's TLS configuration. You can
    #   use this choice with a `ByteMatchStatement`, `RegexMatchStatement`,
    #   `RegexPatternSetReferenceStatement`, or `SizeConstraintStatement`.
    #   You can't use it with `SqliMatchStatement` or `XssMatchStatement`.
    #   You can obtain the JA3 fingerprint for client requests from the web
    #   ACL logs. If WAF is able to calculate the fingerprint, it includes
    #   it in the logs. For information about the logging fields, see [Log
    #   fields](https://docs.aws.amazon.com/waf/latest/developerguide/logging-fields.html)
    #   in the *WAF Developer Guide*.
    # - `HeaderOrder`: The list of header names to match for. WAF creates a
    #   string that contains the ordered list of header names, from the
    #   headers in the web request, and then matches against that string.
    #
    # If `SearchString` includes alphabetic characters A-Z and a-z, note
    # that the value is case sensitive.
    #
    # **If you're using the WAF API**
    #
    # Specify a base64-encoded version of the value. The maximum length of
    # the value before you base64-encode it is 200 bytes.
    #
    # For example, suppose the value of `Type` is `HEADER` and the value of
    # `Data` is `User-Agent`. If you want to search the `User-Agent` header
    # for the value `BadBot`, you base64-encode `BadBot` using MIME
    # base64-encoding and include the resulting value, `QmFkQm90`, in the
    # value of `SearchString`.
    #
    # **If you're using the CLI or one of the Amazon Web Services SDKs**
    #
    # The value that you want WAF to search for. The SDK automatically
    # base64 encodes the value.
    member search_string : ::Bytes, "SearchString", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # The part of the web request that you want WAF to inspect.
    member field_to_match : AWS::WAFV2::FieldToMatch, "FieldToMatch", required: true

    # **Required.**
    # Text transformations eliminate some of the unusual formatting that
    # attackers use in web requests in an effort to bypass detection. Text
    # transformations are used in rule match statements, to transform the
    # `FieldToMatch` request component before inspecting it, and they're
    # used in rate-based rule statements, to transform request components
    # before using them as custom aggregation keys. If you specify one or
    # more transformations to apply, WAF performs all transformations on the
    # specified content, starting from the lowest priority setting, and then
    # uses the transformed component contents.
    member text_transformations : ::Array(AWS::WAFV2::TextTransformation), "TextTransformations", required: true

    # **Required.**
    # The area within the portion of the web request that you want WAF to
    # search for `SearchString`. Valid values include the following:
    #
    # **CONTAINS**
    #
    # The specified part of the web request must include the value of
    # `SearchString`, but the location doesn't matter.
    #
    # **CONTAINS_WORD**
    #
    # The specified part of the web request must include the value of
    # `SearchString`, and `SearchString` must contain only alphanumeric
    # characters or underscore (A-Z, a-z, 0-9, or _). In addition,
    # `SearchString` must be a word, which means that both of the following
    # are true:
    #
    # - `SearchString` is at the beginning of the specified part of the web
    #   request or is preceded by a character other than an alphanumeric
    #   character or underscore (_). Examples include the value of a header
    #   and `;BadBot`.
    # - `SearchString` is at the end of the specified part of the web
    #   request or is followed by a character other than an alphanumeric
    #   character or underscore (_), for example, `BadBot;` and `-BadBot;`.
    #
    # **EXACTLY**
    #
    # The value of the specified part of the web request must exactly match
    # the value of `SearchString`.
    #
    # **STARTS_WITH**
    #
    # The value of `SearchString` must appear at the beginning of the
    # specified part of the web request.
    #
    # **ENDS_WITH**
    #
    # The value of `SearchString` must appear at the end of the specified
    # part of the web request.
    member positional_constraint : (AWS::WAFV2::PositionalConstraint | ::String), "PositionalConstraint", converter: AWS::WAFV2::Converters::PositionalConstraint, required: true

    # Pre-parse text transformations normalize the raw query string before
    # WAF parses it into individual query arguments. They are applied before
    # the standard text transformations. Pre-parse text transformations are
    # only supported when `FieldToMatch` is `SingleQueryArgument` or
    # `AllQueryArguments`. You can specify up to 10 pre-parse text
    # transformations per rule statement.
    member pre_parse_text_transformations : ::Array(AWS::WAFV2::PreParseTextTransformation), "PreParseTextTransformations"

    define_shape_methods
  end

  # Specifies that WAF should run a `CAPTCHA` check against the request:
  #
  # - If the request includes a valid, unexpired `CAPTCHA` token, WAF
  #   applies any custom request handling and labels that you've configured
  #   and then allows the web request inspection to proceed to the next
  #   rule, similar to a `CountAction`.
  # - If the request doesn't include a valid, unexpired token, WAF
  #   discontinues the web ACL evaluation of the request and blocks it from
  #   going to its intended destination. WAF generates a response that it
  #   sends back to the client, which includes the following: The header
  #   `x-amzn-waf-action` with a value of `captcha`.
  # - The HTTP status code `405 Method Not Allowed`.
  # - If the request contains an `Accept` header with a value of
  #   `text/html`, the response includes a `CAPTCHA` JavaScript page
  #   interstitial.
  #
  # You can configure the expiration time in the `CaptchaConfig`
  # `ImmunityTimeProperty` setting at the rule and web ACL level. The rule
  # setting overrides the web ACL setting.
  #
  # This action option is available for rules. It isn't available for web
  # ACL default actions.
  class CaptchaAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Defines custom handling for the web request, used when the `CAPTCHA`
    # inspection determines that the request's token is valid and unexpired.
    #
    # For information about customizing web requests and responses, see
    # [Customizing web requests and responses in
    # WAF](https://docs.aws.amazon.com/waf/latest/developerguide/waf-custom-request-response.html)
    # in the *WAF Developer Guide*.
    member custom_request_handling : AWS::WAFV2::CustomRequestHandling, "CustomRequestHandling"

    define_shape_methods
  end

  # Specifies how WAF should handle `CAPTCHA` evaluations. This is available
  # at the web ACL level and in each rule.
  class CaptchaConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Determines how long a `CAPTCHA` timestamp in the token remains valid
    # after the client successfully solves a `CAPTCHA` puzzle.
    member immunity_time_property : AWS::WAFV2::ImmunityTimeProperty, "ImmunityTimeProperty"

    define_shape_methods
  end

  # The result from the inspection of the web request for a valid `CAPTCHA`
  # token.
  class CaptchaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The HTTP response code indicating the status of the `CAPTCHA` token in
    # the web request. If the token is missing, invalid, or expired, this
    # code is `405 Method Not Allowed`.
    member response_code : ::Int32, "ResponseCode"

    # The time that the `CAPTCHA` was last solved for the supplied token.
    member solve_timestamp : ::Int64, "SolveTimestamp"

    # The reason for failure, populated when the evaluation of the token
    # fails.
    member failure_reason : (AWS::WAFV2::FailureReason | ::String), "FailureReason", converter: AWS::WAFV2::Converters::FailureReason

    define_shape_methods
  end

  # Specifies that WAF should run a `Challenge` check against the request to
  # verify that the request is coming from a legitimate client session:
  #
  # - If the request includes a valid, unexpired challenge token, WAF
  #   applies any custom request handling and labels that you've configured
  #   and then allows the web request inspection to proceed to the next
  #   rule, similar to a `CountAction`.
  # - If the request doesn't include a valid, unexpired challenge token, WAF
  #   discontinues the web ACL evaluation of the request and blocks it from
  #   going to its intended destination. WAF then generates a challenge
  #   response that it sends back to the client, which includes the
  #   following: The header `x-amzn-waf-action` with a value of `challenge`.
  # - The HTTP status code `202 Request Accepted`.
  # - If the request contains an `Accept` header with a value of
  #   `text/html`, the response includes a JavaScript page interstitial with
  #   a challenge script.
  #
  # Challenges run silent browser interrogations in the background, and
  # don't generally affect the end user experience.
  #
  # A challenge enforces token acquisition using an interstitial JavaScript
  # challenge that inspects the client session for legitimate behavior. The
  # challenge blocks bots or at least increases the cost of operating
  # sophisticated bots.
  #
  # After the client session successfully responds to the challenge, it
  # receives a new token from WAF, which the challenge script uses to
  # resubmit the original request.
  #
  # You can configure the expiration time in the `ChallengeConfig`
  # `ImmunityTimeProperty` setting at the rule and web ACL level. The rule
  # setting overrides the web ACL setting.
  #
  # This action option is available for rules. It isn't available for web
  # ACL default actions.
  class ChallengeAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Defines custom handling for the web request, used when the challenge
    # inspection determines that the request's token is valid and unexpired.
    #
    # For information about customizing web requests and responses, see
    # [Customizing web requests and responses in
    # WAF](https://docs.aws.amazon.com/waf/latest/developerguide/waf-custom-request-response.html)
    # in the *WAF Developer Guide*.
    member custom_request_handling : AWS::WAFV2::CustomRequestHandling, "CustomRequestHandling"

    define_shape_methods
  end

  # Specifies how WAF should handle `Challenge` evaluations. This is
  # available at the web ACL level and in each rule.
  class ChallengeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Determines how long a challenge timestamp in the token remains valid
    # after the client successfully responds to a challenge.
    member immunity_time_property : AWS::WAFV2::ImmunityTimeProperty, "ImmunityTimeProperty"

    define_shape_methods
  end

  # Specifies whether the associated CloudFront distribution inserts the WAF
  # challenge JavaScript SDK into the HTML responses that it returns. The
  # structure is empty: including it turns insertion on, and removing it
  # turns insertion off.
  #
  # This is used in the `ChallengeJavascriptSdkInjection` map of the
  # `AssociationConfig` of the web ACL. The map key identifies the resource
  # type and must be `CLOUDFRONT`.
  #
  # JSON specification: `"CLOUDFRONT": {}`
  class ChallengeJavascriptSdkInjectionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The result from the inspection of the web request for a valid challenge
  # token.
  class ChallengeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The HTTP response code indicating the status of the challenge token in
    # the web request. If the token is missing, invalid, or expired, this
    # code is `202 Request Accepted`.
    member response_code : ::Int32, "ResponseCode"

    # The time that the challenge was last solved for the supplied token.
    member solve_timestamp : ::Int64, "SolveTimestamp"

    # The reason for failure, populated when the evaluation of the token
    # fails.
    member failure_reason : (AWS::WAFV2::FailureReason | ::String), "FailureReason", converter: AWS::WAFV2::Converters::FailureReason

    define_shape_methods
  end

  class CheckCapacityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # An array of Rule that you're configuring to use in a rule group or web
    # ACL.
    member rules : ::Array(AWS::WAFV2::Rule), "Rules", required: true

    define_shape_methods
  end

  class CheckCapacityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The capacity required by the rules and scope.
    member capacity : ::Int64, "Capacity", default: 0_i64

    define_shape_methods
  end

  # This is part of the `AWSManagedRulesAntiDDoSRuleSet`
  # `ClientSideActionConfig` configuration in `ManagedRuleGroupConfig`.
  class ClientSideAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Determines whether to use the `AWSManagedRulesAntiDDoSRuleSet` rules
    # `ChallengeAllDuringEvent` and `ChallengeDDoSRequests` in the rule
    # group evaluation and the related label
    # `awswaf:managed:aws:anti-ddos:challengeable-request`.
    #
    # - If usage is enabled: The managed rule group adds the label
    #   `awswaf:managed:aws:anti-ddos:challengeable-request` to any web
    #   request that does not match the regular expressions provided in the
    #   `ClientSideAction` setting `ExemptUriRegularExpressions`.
    # - The two rules are evaluated against web requests for protected
    #   resources that are experiencing a DDoS attack. The two rules only
    #   apply their action to matching requests that have the label
    #   `awswaf:managed:aws:anti-ddos:challengeable-request`.
    #
    # If usage is disabled:
    #
    # - The managed rule group doesn't add the label
    #   `awswaf:managed:aws:anti-ddos:challengeable-request` to any web
    #   requests.
    # - The two rules are not evaluated.
    # - None of the other `ClientSideAction` settings have any effect.
    #
    # **Note:**
    #
    # This setting only enables or disables the use of the two anti-DDOS
    # rules `ChallengeAllDuringEvent` and `ChallengeDDoSRequests` in the
    # anti-DDoS managed rule group.
    #
    # This setting doesn't alter the action setting in the two rules. To
    # override the actions used by the rules `ChallengeAllDuringEvent` and
    # `ChallengeDDoSRequests`, enable this setting, and then override the
    # rule actions in the usual way, in your managed rule group
    # configuration.
    member usage_of_action : (AWS::WAFV2::UsageOfAction | ::String), "UsageOfAction", converter: AWS::WAFV2::Converters::UsageOfAction, required: true

    # The sensitivity that the rule group rule `ChallengeDDoSRequests` uses
    # when matching against the DDoS suspicion labeling on a request. The
    # managed rule group adds the labeling during DDoS events, before the
    # `ChallengeDDoSRequests` rule runs.
    #
    # The higher the sensitivity, the more levels of labeling that the rule
    # matches:
    #
    # - Low sensitivity is less sensitive, causing the rule to match only on
    #   the most likely participants in an attack, which are the requests
    #   with the high suspicion label
    #   `awswaf:managed:aws:anti-ddos:high-suspicion-ddos-request`.
    # - Medium sensitivity causes the rule to match on the medium and high
    #   suspicion labels.
    # - High sensitivity causes the rule to match on all of the suspicion
    #   labels: low, medium, and high.
    #
    # Default: `HIGH`
    member sensitivity : (AWS::WAFV2::SensitivityToAct | ::String), "Sensitivity", converter: AWS::WAFV2::Converters::SensitivityToAct

    # The regular expression to match against the request's host followed by
    # its normalized URI path, used to identify requests that can't handle a
    # silent browser challenge. When the `ClientSideAction` setting
    # `UsageOfAction` is enabled, the managed rule group uses this setting
    # to determine which requests to label with
    # `awswaf:managed:aws:anti-ddos:challengeable-request`. If
    # `UsageOfAction` is disabled, this setting has no effect and the
    # managed rule group doesn't add the label to any requests.
    #
    # WAF matches against the host immediately followed by the normalized
    # URI path and doesn't include the scheme, the query string, or the
    # fragment. For example, `www.example.com/api/orders`. Because the match
    # begins with the host, a pattern anchored to the start of the path,
    # such as `^/api/`, never matches. WAF normalizes the path first,
    # removing empty segments (including a trailing slash) and single-dot
    # (`.`) segments and resolving double-dot (`..`) segments, so `/api/` is
    # evaluated as `/api`. Only `GET` requests are challengeable.
    #
    # The anti-DDoS managed rule group doesn't evaluate the rules
    # `ChallengeDDoSRequests` or `ChallengeAllDuringEvent` for web requests
    # that match this regex. This is true regardless of whether you override
    # the rule action for either of the rules in your web ACL configuration.
    #
    # Amazon Web Services recommends using a regular expression.
    #
    # This setting is required if `UsageOfAction` is set to `ENABLED`. If
    # required, you can provide between 1 and 5 regex objects in the array
    # of settings.
    #
    # Amazon Web Services recommends starting with the following setting.
    # Review and update it for your application's needs:
    #
    # `\/api(\/|$)|\.(acc|avi|css|gif|jpe?g|js|mp[34]|ogg|otf|pdf|png|tiff?|ttf|webm|webp|woff2?)$`
    member exempt_uri_regular_expressions : ::Array(AWS::WAFV2::Regex), "ExemptUriRegularExpressions"

    define_shape_methods
  end

  # This is part of the configuration for the managed rules
  # `AWSManagedRulesAntiDDoSRuleSet` in `ManagedRuleGroupConfig`.
  class ClientSideActionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Configuration for the use of the `AWSManagedRulesAntiDDoSRuleSet`
    # rules `ChallengeAllDuringEvent` and `ChallengeDDoSRequests`.
    #
    # **Note:**
    #
    # This setting isn't related to the configuration of the `Challenge`
    # action itself. It only configures the use of the two anti-DDoS rules
    # named here.
    #
    # You can enable or disable the use of these rules, and you can
    # configure how to use them when they are enabled.
    member challenge : AWS::WAFV2::ClientSideAction, "Challenge", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::ComparisonOperator, ComparisonOperator,
    {Eq, "EQ", ""},
    {Ne, "NE", ""},
    {Le, "LE", ""},
    {Lt, "LT", ""},
    {Ge, "GE", ""},
    {Gt, "GT", ""},
  )

  # A single match condition for a Filter.
  class Condition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A single action condition. This is the action setting that a log
    # record must contain in order to meet the condition.
    member action_condition : AWS::WAFV2::ActionCondition, "ActionCondition"

    # A single label name condition. This is the fully qualified label name
    # that a log record must contain in order to meet the condition. Fully
    # qualified labels have a prefix, optional namespaces, and label name.
    # The prefix identifies the rule group or web ACL context of the rule
    # that added the label.
    member label_name_condition : AWS::WAFV2::LabelNameCondition, "LabelNameCondition"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::Confidence, Confidence,
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
  )

  # The blockchain network for a connected account. Production networks
  # only. Test networks are not supported because connected accounts settle
  # production payments only.
  #
  # Valid values:
  #
  # - `BASE` - Base mainnet.
  # - `SOLANA` - Solana mainnet.
  ::AWS::Core.define_aws_enum(::AWS::WAFV2::ConnectedAccountChain, ConnectedAccountChain,
    {Base, "BASE", ""},
    {Solana, "SOLANA", ""},
  )

  # A per-network configuration for a connected account, specifying the
  # blockchain network and the price per request. Unlike `PaymentNetwork`,
  # you do not provide a wallet address; the receiving address is managed
  # for the connected account.
  class ConnectedAccountChainConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The blockchain network for receiving payments through the connected
    # account. Test networks are not supported for connected accounts.
    #
    # Valid values:
    #
    # - `BASE` - Base mainnet.
    # - `SOLANA` - Solana mainnet.
    member chain : (AWS::WAFV2::ConnectedAccountChain | ::String), "Chain", converter: AWS::WAFV2::Converters::ConnectedAccountChain, required: true

    # **Required.**
    # The price configuration for this network. Currently supports a single
    # price entry in USDC.
    member prices : ::Array(AWS::WAFV2::ConnectedAccountPrice), "Prices", required: true

    define_shape_methods
  end

  # A connected account configuration for AI bot monetization. Specifies the
  # connected account that payments settle to and the per-network pricing.
  # Settlement through a connected account is an alternative to the
  # self-managed wallets in `CryptoConfig`; wallet addresses are managed for
  # the connected account rather than configured by you. If the referenced
  # connected account is not active or not enabled for crypto settlement,
  # the `CreateWebACL`, `UpdateWebACL`, `CreateRuleGroup`, or
  # `UpdateRuleGroup` request that includes it is rejected. Specifically, a
  # request that references the account is rejected with
  # `WAFInvalidOperationException` if the account or its crypto settlement
  # capability isn't active, `WAFNonexistentItemException` if the ARN no
  # longer exists, `AccessDeniedException` if you don't have
  # `payments:GetConnectedAccount`, or `WAFInvalidParameterException` if the
  # ARN is invalid or the partition is unsupported. Connected accounts are
  # available only in the commercial Amazon Web Services partition.
  class ConnectedAccountConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the connected account that payments
    # settle to. You obtain this ARN from Payment preferences > Connected
    # accounts in the Amazon Web Services Billing and Cost Management
    # console. For more information, see [Managing connected
    # accounts](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/manage-connected-accounts.html).
    # The connected account must be active and enabled for crypto
    # settlement; otherwise the request is rejected. To use a connected
    # account, you must have the `payments:GetConnectedAccount` permission
    # on this ARN.
    member connected_account_arn : ::String, "ConnectedAccountArn", required: true

    # **Required.**
    # The per-network configurations for the connected account. You can
    # specify 1 to 2 networks. Each entry specifies a blockchain network and
    # the price for each request.
    member payment_networks : ::Array(AWS::WAFV2::ConnectedAccountChainConfig), "PaymentNetworks", required: true

    define_shape_methods
  end

  # The price per request for a connected account payment network,
  # specifying the amount and cryptocurrency.
  class ConnectedAccountPrice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The price per request as a decimal string in the specified currency.
    # Valid values range from 0.01 to 999999.99 USDC, with up to two decimal
    # places. Sub-cent amounts are not supported.
    member amount : ::String, "Amount", required: true

    # **Required.**
    # The cryptocurrency for payment. Currently only `USDC` is supported.
    member currency : (AWS::WAFV2::CryptoCurrency | ::String), "Currency", converter: AWS::WAFV2::Converters::CryptoCurrency, required: true

    define_shape_methods
  end

  # The filter to use to identify the subset of cookies to inspect in a web
  # request.
  #
  # You must specify exactly one setting: either `All`, `IncludedCookies`,
  # or `ExcludedCookies`.
  #
  # Example JSON: `"MatchPattern": { "IncludedCookies": [ "session-id-time",
  # "session-id" ] }`
  class CookieMatchPattern
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Inspect all cookies.
    member all : AWS::WAFV2::All, "All"

    # Inspect only the cookies that have a key that matches one of the
    # strings specified here.
    member included_cookies : ::Array(::String), "IncludedCookies"

    # Inspect only the cookies whose keys don't match any of the strings
    # specified here.
    member excluded_cookies : ::Array(::String), "ExcludedCookies"

    define_shape_methods
  end

  # Inspect the cookies in the web request. You can specify the parts of the
  # cookies to inspect and you can narrow the set of cookies to inspect by
  # including or excluding specific keys.
  #
  # This is used to indicate the web request component to inspect, in the
  # FieldToMatch specification.
  #
  # Example JSON: `"Cookies": { "MatchPattern": { "All": {} }, "MatchScope":
  # "KEY", "OversizeHandling": "MATCH" }`
  class Cookies
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The filter to use to identify the subset of cookies to inspect in a
    # web request.
    #
    # You must specify exactly one setting: either `All`, `IncludedCookies`,
    # or `ExcludedCookies`.
    #
    # Example JSON: `"MatchPattern": { "IncludedCookies": [
    # "session-id-time", "session-id" ] }`
    member match_pattern : AWS::WAFV2::CookieMatchPattern, "MatchPattern", required: true

    # **Required.**
    # The parts of the cookies to inspect with the rule inspection criteria.
    # If you specify `ALL`, WAF inspects both keys and values.
    #
    # `All` does not require a match to be found in the keys and a match to
    # be found in the values. It requires a match to be found in the keys or
    # the values or both. To require a match in the keys and in the values,
    # use a logical `AND` statement to combine two match rules, one that
    # inspects the keys and another that inspects the values.
    member match_scope : (AWS::WAFV2::MapMatchScope | ::String), "MatchScope", converter: AWS::WAFV2::Converters::MapMatchScope, required: true

    # **Required.**
    # What WAF should do if the cookies of the request are more numerous or
    # larger than WAF can inspect. WAF does not support inspecting the
    # entire contents of request cookies when they exceed 8 KB (8192 bytes)
    # or 200 total cookies. The underlying host service forwards a maximum
    # of 200 cookies and at most 8 KB of cookie contents to WAF.
    #
    # The options for oversize handling are the following:
    #
    # - `CONTINUE` - Inspect the available cookies normally, according to
    #   the rule inspection criteria.
    # - `MATCH` - Treat the web request as matching the rule statement. WAF
    #   applies the rule action to the request.
    # - `NO_MATCH` - Treat the web request as not matching the rule
    #   statement.
    member oversize_handling : (AWS::WAFV2::OversizeHandling | ::String), "OversizeHandling", converter: AWS::WAFV2::Converters::OversizeHandling, required: true

    define_shape_methods
  end

  # Specifies that WAF should count the request. Optionally defines
  # additional custom handling for the request.
  #
  # This is used in the context of other settings, for example to specify
  # values for RuleAction and web ACL DefaultAction.
  class CountAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Defines custom handling for the web request.
    #
    # For information about customizing web requests and responses, see
    # [Customizing web requests and responses in
    # WAF](https://docs.aws.amazon.com/waf/latest/developerguide/waf-custom-request-response.html)
    # in the *WAF Developer Guide*.
    member custom_request_handling : AWS::WAFV2::CustomRequestHandling, "CustomRequestHandling"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::CountryCode, CountryCode,
    {Af, "AF", ""},
    {Ax, "AX", ""},
    {Al, "AL", ""},
    {Dz, "DZ", ""},
    {As, "AS", ""},
    {Ad, "AD", ""},
    {Ao, "AO", ""},
    {Ai, "AI", ""},
    {Aq, "AQ", ""},
    {Ag, "AG", ""},
    {Ar, "AR", ""},
    {Am, "AM", ""},
    {Aw, "AW", ""},
    {Au, "AU", ""},
    {At, "AT", ""},
    {Az, "AZ", ""},
    {Bs, "BS", ""},
    {Bh, "BH", ""},
    {Bd, "BD", ""},
    {Bb, "BB", ""},
    {By, "BY", ""},
    {Be, "BE", ""},
    {Bz, "BZ", ""},
    {Bj, "BJ", ""},
    {Bm, "BM", ""},
    {Bt, "BT", ""},
    {Bo, "BO", ""},
    {Bq, "BQ", ""},
    {Ba, "BA", ""},
    {Bw, "BW", ""},
    {Bv, "BV", ""},
    {Br, "BR", ""},
    {Io, "IO", ""},
    {Bn, "BN", ""},
    {Bg, "BG", ""},
    {Bf, "BF", ""},
    {Bi, "BI", ""},
    {Kh, "KH", ""},
    {Cm, "CM", ""},
    {Ca, "CA", ""},
    {Cv, "CV", ""},
    {Ky, "KY", ""},
    {Cf, "CF", ""},
    {Td, "TD", ""},
    {Cl, "CL", ""},
    {Cn, "CN", ""},
    {Cx, "CX", ""},
    {Cc, "CC", ""},
    {Co, "CO", ""},
    {Km, "KM", ""},
    {Cg, "CG", ""},
    {Cd, "CD", ""},
    {Ck, "CK", ""},
    {Cr, "CR", ""},
    {Ci, "CI", ""},
    {Hr, "HR", ""},
    {Cu, "CU", ""},
    {Cw, "CW", ""},
    {Cy, "CY", ""},
    {Cz, "CZ", ""},
    {Dk, "DK", ""},
    {Dj, "DJ", ""},
    {Dm, "DM", ""},
    {Do, "DO", ""},
    {Ec, "EC", ""},
    {Eg, "EG", ""},
    {Sv, "SV", ""},
    {Gq, "GQ", ""},
    {Er, "ER", ""},
    {Ee, "EE", ""},
    {Et, "ET", ""},
    {Fk, "FK", ""},
    {Fo, "FO", ""},
    {Fj, "FJ", ""},
    {Fi, "FI", ""},
    {Fr, "FR", ""},
    {Gf, "GF", ""},
    {Pf, "PF", ""},
    {Tf, "TF", ""},
    {Ga, "GA", ""},
    {Gm, "GM", ""},
    {Ge, "GE", ""},
    {De, "DE", ""},
    {Gh, "GH", ""},
    {Gi, "GI", ""},
    {Gr, "GR", ""},
    {Gl, "GL", ""},
    {Gd, "GD", ""},
    {Gp, "GP", ""},
    {Gu, "GU", ""},
    {Gt, "GT", ""},
    {Gg, "GG", ""},
    {Gn, "GN", ""},
    {Gw, "GW", ""},
    {Gy, "GY", ""},
    {Ht, "HT", ""},
    {Hm, "HM", ""},
    {Va, "VA", ""},
    {Hn, "HN", ""},
    {Hk, "HK", ""},
    {Hu, "HU", ""},
    {Is, "IS", ""},
    {In, "IN", ""},
    {Id, "ID", ""},
    {Ir, "IR", ""},
    {Iq, "IQ", ""},
    {Ie, "IE", ""},
    {Im, "IM", ""},
    {Il, "IL", ""},
    {It, "IT", ""},
    {Jm, "JM", ""},
    {Jp, "JP", ""},
    {Je, "JE", ""},
    {Jo, "JO", ""},
    {Kz, "KZ", ""},
    {Ke, "KE", ""},
    {Ki, "KI", ""},
    {Kp, "KP", ""},
    {Kr, "KR", ""},
    {Kw, "KW", ""},
    {Kg, "KG", ""},
    {La, "LA", ""},
    {Lv, "LV", ""},
    {Lb, "LB", ""},
    {Ls, "LS", ""},
    {Lr, "LR", ""},
    {Ly, "LY", ""},
    {Li, "LI", ""},
    {Lt, "LT", ""},
    {Lu, "LU", ""},
    {Mo, "MO", ""},
    {Mk, "MK", ""},
    {Mg, "MG", ""},
    {Mw, "MW", ""},
    {My, "MY", ""},
    {Mv, "MV", ""},
    {Ml, "ML", ""},
    {Mt, "MT", ""},
    {Mh, "MH", ""},
    {Mq, "MQ", ""},
    {Mr, "MR", ""},
    {Mu, "MU", ""},
    {Yt, "YT", ""},
    {Mx, "MX", ""},
    {Fm, "FM", ""},
    {Md, "MD", ""},
    {Mc, "MC", ""},
    {Mn, "MN", ""},
    {Me, "ME", ""},
    {Ms, "MS", ""},
    {Ma, "MA", ""},
    {Mz, "MZ", ""},
    {Mm, "MM", ""},
    {Na, "NA", ""},
    {Nr, "NR", ""},
    {Np, "NP", ""},
    {Nl, "NL", ""},
    {Nc, "NC", ""},
    {Nz, "NZ", ""},
    {Ni, "NI", ""},
    {Ne, "NE", ""},
    {Ng, "NG", ""},
    {Nu, "NU", ""},
    {Nf, "NF", ""},
    {Mp, "MP", ""},
    {No, "NO", ""},
    {Om, "OM", ""},
    {Pk, "PK", ""},
    {Pw, "PW", ""},
    {Ps, "PS", ""},
    {Pa, "PA", ""},
    {Pg, "PG", ""},
    {Py, "PY", ""},
    {Pe, "PE", ""},
    {Ph, "PH", ""},
    {Pn, "PN", ""},
    {Pl, "PL", ""},
    {Pt, "PT", ""},
    {Pr, "PR", ""},
    {Qa, "QA", ""},
    {Re, "RE", ""},
    {Ro, "RO", ""},
    {Ru, "RU", ""},
    {Rw, "RW", ""},
    {Bl, "BL", ""},
    {Sh, "SH", ""},
    {Kn, "KN", ""},
    {Lc, "LC", ""},
    {Mf, "MF", ""},
    {Pm, "PM", ""},
    {Vc, "VC", ""},
    {Ws, "WS", ""},
    {Sm, "SM", ""},
    {St, "ST", ""},
    {Sa, "SA", ""},
    {Sn, "SN", ""},
    {Rs, "RS", ""},
    {Sc, "SC", ""},
    {Sl, "SL", ""},
    {Sg, "SG", ""},
    {Sx, "SX", ""},
    {Sk, "SK", ""},
    {Si, "SI", ""},
    {Sb, "SB", ""},
    {So, "SO", ""},
    {Za, "ZA", ""},
    {Gs, "GS", ""},
    {Ss, "SS", ""},
    {Es, "ES", ""},
    {Lk, "LK", ""},
    {Sd, "SD", ""},
    {Sr, "SR", ""},
    {Sj, "SJ", ""},
    {Sz, "SZ", ""},
    {Se, "SE", ""},
    {Ch, "CH", ""},
    {Sy, "SY", ""},
    {Tw, "TW", ""},
    {Tj, "TJ", ""},
    {Tz, "TZ", ""},
    {Th, "TH", ""},
    {Tl, "TL", ""},
    {Tg, "TG", ""},
    {Tk, "TK", ""},
    {To, "TO", ""},
    {Tt, "TT", ""},
    {Tn, "TN", ""},
    {Tr, "TR", ""},
    {Tm, "TM", ""},
    {Tc, "TC", ""},
    {Tv, "TV", ""},
    {Ug, "UG", ""},
    {Ua, "UA", ""},
    {Ae, "AE", ""},
    {Gb, "GB", ""},
    {Us, "US", ""},
    {Um, "UM", ""},
    {Uy, "UY", ""},
    {Uz, "UZ", ""},
    {Vu, "VU", ""},
    {Ve, "VE", ""},
    {Vn, "VN", ""},
    {Vg, "VG", ""},
    {Vi, "VI", ""},
    {Wf, "WF", ""},
    {Eh, "EH", ""},
    {Ye, "YE", ""},
    {Zm, "ZM", ""},
    {Zw, "ZW", ""},
    {Xk, "XK", ""},
  )

  class CreateAPIKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # The client application domains that you want to use this API key for.
    #
    # Example JSON: `"TokenDomains": ["abc.com", "store.abc.com"]`
    #
    # Public suffixes aren't allowed. For example, you can't use `gov.au` or
    # `co.uk` as token domains.
    member token_domains : ::Array(::String), "TokenDomains", required: true

    define_shape_methods
  end

  class CreateAPIKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The generated, encrypted API key. You can copy this for use in your
    # JavaScript CAPTCHA integration.
    member api_key : ::String, "APIKey"

    define_shape_methods
  end

  class CreateIPSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the IP set. You cannot change the name of an `IPSet` after
    # you create it.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # A description of the IP set that helps with identification.
    member description : ::String, "Description"

    # **Required.**
    # The version of the IP addresses, either `IPV4` or `IPV6`.
    member ip_address_version : (AWS::WAFV2::IPAddressVersion | ::String), "IPAddressVersion", converter: AWS::WAFV2::Converters::IPAddressVersion, required: true

    # **Required.**
    # Contains an array of strings that specifies zero or more IP addresses
    # or blocks of IP addresses that you want WAF to inspect for in incoming
    # requests. All addresses must be specified using Classless Inter-Domain
    # Routing (CIDR) notation. WAF supports all IPv4 and IPv6 CIDR ranges
    # except for `/0`.
    #
    # Example address strings:
    #
    # - For requests that originated from the IP address 192.0.2.44, specify
    #   `192.0.2.44/32`.
    # - For requests that originated from IP addresses from 192.0.2.0 to
    #   192.0.2.255, specify `192.0.2.0/24`.
    # - For requests that originated from the IP address
    #   1111:0000:0000:0000:0000:0000:0000:0111, specify
    #   `1111:0000:0000:0000:0000:0000:0000:0111/128`.
    # - For requests that originated from IP addresses
    #   1111:0000:0000:0000:0000:0000:0000:0000 to
    #   1111:0000:0000:0000:ffff:ffff:ffff:ffff, specify
    #   `1111:0000:0000:0000:0000:0000:0000:0000/64`.
    #
    # For more information about CIDR notation, see the Wikipedia entry
    # [Classless Inter-Domain
    # Routing](https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing).
    #
    # Example JSON `Addresses` specifications:
    #
    # - Empty array: `"Addresses": []`
    # - Array with one address: `"Addresses": ["192.0.2.44/32"]`
    # - Array with three addresses: `"Addresses": ["192.0.2.44/32",
    #   "192.0.2.0/24", "192.0.0.0/16"]`
    # - INVALID specification: `"Addresses": [""]` INVALID
    member addresses : ::Array(::String), "Addresses", required: true

    # An array of key:value pairs to associate with the resource.
    member tags : ::Array(AWS::WAFV2::Tag), "Tags"

    define_shape_methods
  end

  class CreateIPSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # High-level information about an IPSet, returned by operations like
    # create and list. This provides information like the ID, that you can
    # use to retrieve and manage an `IPSet`, and the ARN, that you provide
    # to the IPSetReferenceStatement to use the address set in a Rule.
    member summary : AWS::WAFV2::IPSetSummary, "Summary"

    define_shape_methods
  end

  class CreateRegexPatternSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the set. You cannot change the name after you create the
    # set.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # A description of the set that helps with identification.
    member description : ::String, "Description"

    # **Required.**
    # Array of regular expression strings.
    member regular_expression_list : ::Array(AWS::WAFV2::Regex), "RegularExpressionList", required: true

    # An array of key:value pairs to associate with the resource.
    member tags : ::Array(AWS::WAFV2::Tag), "Tags"

    define_shape_methods
  end

  class CreateRegexPatternSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # High-level information about a RegexPatternSet, returned by operations
    # like create and list. This provides information like the ID, that you
    # can use to retrieve and manage a `RegexPatternSet`, and the ARN, that
    # you provide to the RegexPatternSetReferenceStatement to use the
    # pattern set in a Rule.
    member summary : AWS::WAFV2::RegexPatternSetSummary, "Summary"

    define_shape_methods
  end

  class CreateRuleGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the rule group. You cannot change the name of a rule group
    # after you create it.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # The web ACL capacity units (WCUs) required for this rule group.
    #
    # When you create your own rule group, you define this, and you cannot
    # change it after creation. When you add or modify the rules in a rule
    # group, WAF enforces this limit. You can check the capacity for a set
    # of rules using CheckCapacity.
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
    member capacity : ::Int64, "Capacity", required: true

    # A description of the rule group that helps with identification.
    member description : ::String, "Description"

    # The Rule statements used to identify the web requests that you want to
    # manage. Each rule includes one top-level statement that WAF uses to
    # identify matching web requests, and parameters that govern how WAF
    # handles them.
    member rules : ::Array(AWS::WAFV2::Rule), "Rules"

    # **Required.**
    # Defines and enables Amazon CloudWatch metrics and web request sample
    # collection.
    member visibility_config : AWS::WAFV2::VisibilityConfig, "VisibilityConfig", required: true

    # An array of key:value pairs to associate with the resource.
    member tags : ::Array(AWS::WAFV2::Tag), "Tags"

    # A map of custom response keys and content bodies. When you create a
    # rule with a block action, you can send a custom response to the web
    # request. You define these for the rule group, and then use them in the
    # rules that you define in the rule group.
    #
    # For information about customizing web requests and responses, see
    # [Customizing web requests and responses in
    # WAF](https://docs.aws.amazon.com/waf/latest/developerguide/waf-custom-request-response.html)
    # in the *WAF Developer Guide*.
    #
    # For information about the limits on count and size for custom request
    # and response settings, see [WAF
    # quotas](https://docs.aws.amazon.com/waf/latest/developerguide/limits.html)
    # in the *WAF Developer Guide*.
    member custom_response_bodies : ::Hash(::String, AWS::WAFV2::CustomResponseBody), "CustomResponseBodies"

    # The monetization configuration for the rule group. Provide this when
    # any rule in the rule group uses the `Monetize` action.
    member monetization_config : AWS::WAFV2::MonetizationConfig, "MonetizationConfig"

    define_shape_methods
  end

  class CreateRuleGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # High-level information about a RuleGroup, returned by operations like
    # create and list. This provides information like the ID, that you can
    # use to retrieve and manage a `RuleGroup`, and the ARN, that you
    # provide to the RuleGroupReferenceStatement to use the rule group in a
    # Rule.
    member summary : AWS::WAFV2::RuleGroupSummary, "Summary"

    define_shape_methods
  end

  class CreateWebACLRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the web ACL. You cannot change the name of a web ACL after
    # you create it.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # The action to perform if none of the `Rules` contained in the `WebACL`
    # match.
    member default_action : AWS::WAFV2::DefaultAction, "DefaultAction", required: true

    # A description of the web ACL that helps with identification.
    member description : ::String, "Description"

    # The Rule statements used to identify the web requests that you want to
    # manage. Each rule includes one top-level statement that WAF uses to
    # identify matching web requests, and parameters that govern how WAF
    # handles them.
    member rules : ::Array(AWS::WAFV2::Rule), "Rules"

    # **Required.**
    # Defines and enables Amazon CloudWatch metrics and web request sample
    # collection.
    member visibility_config : AWS::WAFV2::VisibilityConfig, "VisibilityConfig", required: true

    # Specifies data protection to apply to the web request data for the web
    # ACL. This is a web ACL level data protection option.
    #
    # The data protection that you configure for the web ACL alters the data
    # that's available for any other data collection activity, including
    # your WAF logging destinations, web ACL request sampling, and Amazon
    # Security Lake data collection and management. Your other option for
    # data protection is in the logging configuration, which only affects
    # logging.
    member data_protection_config : AWS::WAFV2::DataProtectionConfig, "DataProtectionConfig"

    # An array of key:value pairs to associate with the resource.
    member tags : ::Array(AWS::WAFV2::Tag), "Tags"

    # A map of custom response keys and content bodies. When you create a
    # rule with a block action, you can send a custom response to the web
    # request. You define these for the web ACL, and then use them in the
    # rules and default actions that you define in the web ACL.
    #
    # For information about customizing web requests and responses, see
    # [Customizing web requests and responses in
    # WAF](https://docs.aws.amazon.com/waf/latest/developerguide/waf-custom-request-response.html)
    # in the *WAF Developer Guide*.
    #
    # For information about the limits on count and size for custom request
    # and response settings, see [WAF
    # quotas](https://docs.aws.amazon.com/waf/latest/developerguide/limits.html)
    # in the *WAF Developer Guide*.
    member custom_response_bodies : ::Hash(::String, AWS::WAFV2::CustomResponseBody), "CustomResponseBodies"

    # Specifies how WAF should handle `CAPTCHA` evaluations for rules that
    # don't have their own `CaptchaConfig` settings. If you don't specify
    # this, WAF uses its default settings for `CaptchaConfig`.
    member captcha_config : AWS::WAFV2::CaptchaConfig, "CaptchaConfig"

    # Specifies how WAF should handle challenge evaluations for rules that
    # don't have their own `ChallengeConfig` settings. If you don't specify
    # this, WAF uses its default settings for `ChallengeConfig`.
    member challenge_config : AWS::WAFV2::ChallengeConfig, "ChallengeConfig"

    # Specifies the domains that WAF should accept in a web request token.
    # This enables the use of tokens across multiple protected websites.
    # When WAF provides a token, it uses the domain of the Amazon Web
    # Services resource that the web ACL is protecting. If you don't specify
    # a list of token domains, WAF accepts tokens only for the domain of the
    # protected resource. With a token domain list, WAF accepts the
    # resource's host domain plus all domains in the token domain list,
    # including their prefixed subdomains.
    #
    # Example JSON: `"TokenDomains": { "mywebsite.com", "myotherwebsite.com"
    # }`
    #
    # Public suffixes aren't allowed. For example, you can't use `gov.au` or
    # `co.uk` as token domains.
    member token_domains : ::Array(::String), "TokenDomains"

    # Specifies custom configurations for the associations between the web
    # ACL and protected resources.
    #
    # Use this to customize the maximum size of the request body that your
    # protected resources forward to WAF for inspection. You can customize
    # this setting for Application Load Balancer, CloudFront, API Gateway,
    # Amazon Cognito, App Runner, Verified Access, or Elastic Load Balancing
    # for Envoy resources. The default setting is 8 KB (8,192 bytes) for
    # Application Load Balancer and 16 KB (16,384 bytes) for the other
    # resource types.
    #
    # **Note:**
    #
    # You are charged additional fees when your protected resources forward
    # body sizes that are larger than the default. For more information, see
    # [WAF Pricing](http://aws.amazon.com/waf/pricing/).
    #
    # For AppSync, the limit is fixed at 8 KB (8,192 bytes).
    #
    # You can also use this to have your CloudFront distributions insert the
    # WAF challenge JavaScript SDK into the HTML responses that they return.
    # For more information, see the `ChallengeJavascriptSdkInjection`
    # setting.
    member association_config : AWS::WAFV2::AssociationConfig, "AssociationConfig"

    # Specifies the type of DDoS protection to apply to web request data for
    # a web ACL. For most scenarios, it is recommended to use the default
    # protection level, `ACTIVE_UNDER_DDOS`. If a web ACL is associated with
    # multiple Application Load Balancers, the changes you make to DDoS
    # protection in that web ACL will apply to all associated Application
    # Load Balancers.
    member on_source_d_do_s_protection_config : AWS::WAFV2::OnSourceDDoSProtectionConfig, "OnSourceDDoSProtectionConfig"

    # Configures the ability for the WAF console to store and retrieve
    # application attributes during the web ACL creation process.
    # Application attributes help WAF give recommendations for protection
    # packs.
    member application_config : AWS::WAFV2::ApplicationConfig, "ApplicationConfig"

    # The monetization configuration for the web ACL. Provide this when any
    # rule in the web ACL uses the `Monetize` action.
    member monetization_config : AWS::WAFV2::MonetizationConfig, "MonetizationConfig"

    # Specifies the security analytics configuration for the web ACL. For
    # more information, see AnalyticsConfig.
    member analytics_config : AWS::WAFV2::AnalyticsConfig, "AnalyticsConfig"

    define_shape_methods
  end

  class CreateWebACLResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # High-level information about a WebACL, returned by operations like
    # create and list. This provides information like the ID, that you can
    # use to retrieve and manage a `WebACL`, and the ARN, that you provide
    # to operations like AssociateWebACL.
    member summary : AWS::WAFV2::WebACLSummary, "Summary"

    define_shape_methods
  end

  # The cryptocurrency payment configuration for AI bot monetization.
  # Contains the list of blockchain payment networks where you receive
  # payments.
  class CryptoConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The blockchain payment networks configured to receive payments. You
    # can specify 1 to 2 networks. All networks must be in the same
    # environment-either all production networks (Base, Solana) or all test
    # networks (Base Sepolia, Solana Devnet).
    member payment_networks : ::Array(AWS::WAFV2::PaymentNetwork), "PaymentNetworks", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::CryptoCurrency, CryptoCurrency,
    {Usdc, "USDC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::Currency, Currency,
    {Usdc, "USDC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::CurrencyMode, CurrencyMode,
    {Real, "REAL", ""},
    {Test, "TEST", ""},
  )

  # A custom header for custom request and response handling. This is used
  # in CustomResponse and CustomRequestHandling.
  class CustomHTTPHeader
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the custom header.
    #
    # For custom request header insertion, when WAF inserts the header into
    # the request, it prefixes this name `x-amzn-waf-`, to avoid confusion
    # with the headers that are already in the request. For example, for the
    # header name `sample`, WAF inserts the header `x-amzn-waf-sample`.
    member name : ::String, "Name", required: true

    # **Required.**
    # The value of the custom header.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # Custom request handling behavior that inserts custom headers into a web
  # request. You can add custom request handling for WAF to use when the
  # rule action doesn't block the request. For example, `CaptchaAction` for
  # requests with valid t okens, and `AllowAction`.
  #
  # For information about customizing web requests and responses, see
  # [Customizing web requests and responses in
  # WAF](https://docs.aws.amazon.com/waf/latest/developerguide/waf-custom-request-response.html)
  # in the *WAF Developer Guide*.
  class CustomRequestHandling
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HTTP headers to insert into the request. Duplicate header names
    # are not allowed.
    #
    # For information about the limits on count and size for custom request
    # and response settings, see [WAF
    # quotas](https://docs.aws.amazon.com/waf/latest/developerguide/limits.html)
    # in the *WAF Developer Guide*.
    member insert_headers : ::Array(AWS::WAFV2::CustomHTTPHeader), "InsertHeaders", required: true

    define_shape_methods
  end

  # A custom response to send to the client. You can define a custom
  # response for rule actions and default web ACL actions that are set to
  # BlockAction.
  #
  # For information about customizing web requests and responses, see
  # [Customizing web requests and responses in
  # WAF](https://docs.aws.amazon.com/waf/latest/developerguide/waf-custom-request-response.html)
  # in the *WAF Developer Guide*.
  class CustomResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HTTP status code to return to the client.
    #
    # For a list of status codes that you can use in your custom responses,
    # see [Supported status codes for custom
    # response](https://docs.aws.amazon.com/waf/latest/developerguide/customizing-the-response-status-codes.html)
    # in the *WAF Developer Guide*.
    member response_code : ::Int32, "ResponseCode", required: true

    # References the response body that you want WAF to return to the web
    # request client. You can define a custom response for a rule action or
    # a default web ACL action that is set to block. To do this, you first
    # define the response body key and value in the `CustomResponseBodies`
    # setting for the WebACL or RuleGroup where you want to use it. Then, in
    # the rule action or web ACL default action `BlockAction` setting, you
    # reference the response body using this key.
    member custom_response_body_key : ::String, "CustomResponseBodyKey"

    # The HTTP headers to use in the response. You can specify any header
    # name except for `content-type`. Duplicate header names are not
    # allowed.
    #
    # For information about the limits on count and size for custom request
    # and response settings, see [WAF
    # quotas](https://docs.aws.amazon.com/waf/latest/developerguide/limits.html)
    # in the *WAF Developer Guide*.
    member response_headers : ::Array(AWS::WAFV2::CustomHTTPHeader), "ResponseHeaders"

    define_shape_methods
  end

  # The response body to use in a custom response to a web request. This is
  # referenced by key from CustomResponse `CustomResponseBodyKey`.
  class CustomResponseBody
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of content in the payload that you are defining in the
    # `Content` string.
    member content_type : (AWS::WAFV2::ResponseContentType | ::String), "ContentType", converter: AWS::WAFV2::Converters::ResponseContentType, required: true

    # **Required.**
    # The payload of the custom response.
    #
    # You can use JSON escape strings in JSON content. To do this, you must
    # specify JSON content in the `ContentType` setting.
    #
    # For information about the limits on count and size for custom request
    # and response settings, see [WAF
    # quotas](https://docs.aws.amazon.com/waf/latest/developerguide/limits.html)
    # in the *WAF Developer Guide*.
    member content : ::String, "Content", required: true

    define_shape_methods
  end

  # A single data point in a revenue time series, representing aggregated
  # monetization metrics for a specific time interval.
  class DataPointEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp for this data point.
    member date : ::Time, "Date", converter: AWS::JSON::EpochSecondsConverter

    # The number of HTTP 402 Payment Required responses served during this
    # interval.
    member monetize_served_count : ::Int64, "MonetizeServedCount", default: 0_i64

    # The number of successfully settled payments during this interval.
    member settled_count : ::Int64, "SettledCount", default: 0_i64

    # The total revenue amount during this interval in the specified
    # currency.
    member total_amount : ::String, "TotalAmount"

    # The bot category for this data point, when grouped by category.
    member category : ::String, "Category"

    # The intent classification for this data point, when grouped by intent.
    member intent : ::String, "Intent"

    # The group-by dimension value for this data point.
    member group_by_value : ::String, "GroupByValue"

    define_shape_methods
  end

  # Specifies the protection behavior for a field type. This is part of the
  # data protection configuration for a web ACL.
  class DataProtection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the field type and optional keys to apply the protection
    # behavior to.
    member field : AWS::WAFV2::FieldToProtect, "Field", required: true

    # **Required.**
    # Specifies how to protect the field. WAF can apply a one-way hash to
    # the field or hard code a string substitution.
    #
    # - One-way hash example:
    #   `ade099751dEXAMPLEHASH2ea9f3393f80dd5d3bEXAMPLEHASH966ae0d3cd5a1e`
    # - Substitution example: `REDACTED`
    member action : (AWS::WAFV2::DataProtectionAction | ::String), "Action", converter: AWS::WAFV2::Converters::DataProtectionAction, required: true

    # Specifies whether to also exclude any rule match details from the data
    # protection you have enabled for a given field. WAF logs these details
    # for non-terminating matching rules and for the terminating matching
    # rule. For additional information, see [Log fields for web ACL
    # traffic](https://docs.aws.amazon.com/waf/latest/developerguide/logging-fields.html)
    # in the *WAF Developer Guide*.
    #
    # Default: `FALSE`
    member exclude_rule_match_details : ::Bool, "ExcludeRuleMatchDetails", default: false

    # Specifies whether to also exclude any rate-based rule details from the
    # data protection you have enabled for a given field. If you specify
    # this exception, RateBasedDetails will show the value of the field. For
    # additional information, see the log field `rateBasedRuleList` at [Log
    # fields for web ACL
    # traffic](https://docs.aws.amazon.com/waf/latest/developerguide/logging-fields.html)
    # in the *WAF Developer Guide*.
    #
    # Default: `FALSE`
    member exclude_rate_based_details : ::Bool, "ExcludeRateBasedDetails", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::DataProtectionAction, DataProtectionAction,
    {Substitution, "SUBSTITUTION", ""},
    {Hash, "HASH", ""},
  )

  # Specifies data protection to apply to the web request data for the web
  # ACL. This is a web ACL level data protection option.
  #
  # The data protection that you configure for the web ACL alters the data
  # that's available for any other data collection activity, including your
  # WAF logging destinations, web ACL request sampling, and Amazon Security
  # Lake data collection and management. Your other option for data
  # protection is in the logging configuration, which only affects logging.
  #
  # This is part of the data protection configuration for a web ACL.
  class DataProtectionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of data protection configurations for specific web request
    # field types. This is defined for each web ACL. WAF applies the
    # specified protection to all web requests that the web ACL inspects.
    member data_protections : ::Array(AWS::WAFV2::DataProtection), "DataProtections", required: true

    define_shape_methods
  end

  # In a WebACL, this is the action that you want WAF to perform when a web
  # request doesn't match any of the rules in the `WebACL`. The default
  # action must be a terminating action.
  class DefaultAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies that WAF should block requests by default.
    member block : AWS::WAFV2::BlockAction, "Block"

    # Specifies that WAF should allow requests by default.
    member allow : AWS::WAFV2::AllowAction, "Allow"

    define_shape_methods
  end

  class DeleteAPIKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # The encrypted API key that you want to delete.
    member api_key : ::String, "APIKey", required: true

    define_shape_methods
  end

  class DeleteAPIKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteFirewallManagerRuleGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the web ACL.
    member web_acl_arn : ::String, "WebACLArn", required: true

    # **Required.**
    # A token used for optimistic locking. WAF returns a token to your `get`
    # and `list` requests, to mark the state of the entity at the time of
    # the request. To make changes to the entity associated with the token,
    # you provide the token to operations like `update` and `delete`. WAF
    # uses the token to ensure that no changes have been made to the entity
    # since you last retrieved it. If a change has been made, the update
    # fails with a `WAFOptimisticLockException`. If this happens, perform
    # another `get`, and use the new token returned by that operation.
    member web_acl_lock_token : ::String, "WebACLLockToken", required: true

    define_shape_methods
  end

  class DeleteFirewallManagerRuleGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token used for optimistic locking. WAF returns a token to your `get`
    # and `list` requests, to mark the state of the entity at the time of
    # the request. To make changes to the entity associated with the token,
    # you provide the token to operations like `update` and `delete`. WAF
    # uses the token to ensure that no changes have been made to the entity
    # since you last retrieved it. If a change has been made, the update
    # fails with a `WAFOptimisticLockException`. If this happens, perform
    # another `get`, and use the new token returned by that operation.
    member next_web_acl_lock_token : ::String, "NextWebACLLockToken"

    define_shape_methods
  end

  class DeleteIPSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the IP set. You cannot change the name of an `IPSet` after
    # you create it.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # A unique identifier for the set. This ID is returned in the responses
    # to create and list commands. You provide it to operations like update
    # and delete.
    member id : ::String, "Id", required: true

    # **Required.**
    # A token used for optimistic locking. WAF returns a token to your `get`
    # and `list` requests, to mark the state of the entity at the time of
    # the request. To make changes to the entity associated with the token,
    # you provide the token to operations like `update` and `delete`. WAF
    # uses the token to ensure that no changes have been made to the entity
    # since you last retrieved it. If a change has been made, the update
    # fails with a `WAFOptimisticLockException`. If this happens, perform
    # another `get`, and use the new token returned by that operation.
    member lock_token : ::String, "LockToken", required: true

    define_shape_methods
  end

  class DeleteIPSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the web ACL from which you want to
    # delete the LoggingConfiguration.
    member resource_arn : ::String, "ResourceArn", required: true

    # Used to distinguish between various logging options. Currently, there
    # is one option.
    #
    # Default: `WAF_LOGS`
    member log_type : (AWS::WAFV2::LogType | ::String), "LogType", converter: AWS::WAFV2::Converters::LogType

    # The owner of the logging configuration, which must be set to
    # `CUSTOMER` for the configurations that you manage.
    #
    # The log scope `SECURITY_LAKE` indicates a configuration that is
    # managed through Amazon Security Lake. You can use Security Lake to
    # collect log and event data from various sources for normalization,
    # analysis, and management. For information, see [Collecting data from
    # Amazon Web Services
    # services](https://docs.aws.amazon.com/security-lake/latest/userguide/internal-sources.html)
    # in the *Amazon Security Lake user guide*.
    #
    # The log scope `CLOUDWATCH_TELEMETRY_RULE_MANAGED` indicates a
    # configuration that is managed through Amazon CloudWatch Logs for
    # telemetry data collection and analysis. For information, see [What is
    # Amazon CloudWatch Logs
    # ?](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/WhatIsCloudWatchLogs.html)
    # in the *Amazon CloudWatch Logs user guide*.
    #
    # Default: `CUSTOMER`
    member log_scope : (AWS::WAFV2::LogScope | ::String), "LogScope", converter: AWS::WAFV2::Converters::LogScope

    define_shape_methods
  end

  class DeleteLoggingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePermissionPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the rule group from which you want
    # to delete the policy.
    #
    # You must be the owner of the rule group to perform this operation.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class DeletePermissionPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRegexPatternSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the set. You cannot change the name after you create the
    # set.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # A unique identifier for the set. This ID is returned in the responses
    # to create and list commands. You provide it to operations like update
    # and delete.
    member id : ::String, "Id", required: true

    # **Required.**
    # A token used for optimistic locking. WAF returns a token to your `get`
    # and `list` requests, to mark the state of the entity at the time of
    # the request. To make changes to the entity associated with the token,
    # you provide the token to operations like `update` and `delete`. WAF
    # uses the token to ensure that no changes have been made to the entity
    # since you last retrieved it. If a change has been made, the update
    # fails with a `WAFOptimisticLockException`. If this happens, perform
    # another `get`, and use the new token returned by that operation.
    member lock_token : ::String, "LockToken", required: true

    define_shape_methods
  end

  class DeleteRegexPatternSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRuleGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the rule group. You cannot change the name of a rule group
    # after you create it.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # A unique identifier for the rule group. This ID is returned in the
    # responses to create and list commands. You provide it to operations
    # like update and delete.
    member id : ::String, "Id", required: true

    # **Required.**
    # A token used for optimistic locking. WAF returns a token to your `get`
    # and `list` requests, to mark the state of the entity at the time of
    # the request. To make changes to the entity associated with the token,
    # you provide the token to operations like `update` and `delete`. WAF
    # uses the token to ensure that no changes have been made to the entity
    # since you last retrieved it. If a change has been made, the update
    # fails with a `WAFOptimisticLockException`. If this happens, perform
    # another `get`, and use the new token returned by that operation.
    member lock_token : ::String, "LockToken", required: true

    define_shape_methods
  end

  class DeleteRuleGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteWebACLRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the web ACL. You cannot change the name of a web ACL after
    # you create it.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # The unique identifier for the web ACL. This ID is returned in the
    # responses to create and list commands. You provide it to operations
    # like update and delete.
    member id : ::String, "Id", required: true

    # **Required.**
    # A token used for optimistic locking. WAF returns a token to your `get`
    # and `list` requests, to mark the state of the entity at the time of
    # the request. To make changes to the entity associated with the token,
    # you provide the token to operations like `update` and `delete`. WAF
    # uses the token to ensure that no changes have been made to the entity
    # since you last retrieved it. If a change has been made, the update
    # fails with a `WAFOptimisticLockException`. If this happens, perform
    # another `get`, and use the new token returned by that operation.
    member lock_token : ::String, "LockToken", required: true

    define_shape_methods
  end

  class DeleteWebACLResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeAllManagedProductsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    define_shape_methods
  end

  class DescribeAllManagedProductsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # High-level information for the Amazon Web Services Managed Rules rule
    # groups and Amazon Web Services Marketplace managed rule groups.
    member managed_products : ::Array(AWS::WAFV2::ManagedProductDescriptor), "ManagedProducts"

    define_shape_methods
  end

  class DescribeManagedProductsByVendorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the managed rule group vendor. You use this, along with
    # the rule group name, to identify a rule group.
    member vendor_name : ::String, "VendorName", required: true

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    define_shape_methods
  end

  class DescribeManagedProductsByVendorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # High-level information for the managed rule groups owned by the
    # specified vendor.
    member managed_products : ::Array(AWS::WAFV2::ManagedProductDescriptor), "ManagedProducts"

    define_shape_methods
  end

  class DescribeManagedRuleGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the managed rule group vendor. You use this, along with
    # the rule group name, to identify a rule group.
    member vendor_name : ::String, "VendorName", required: true

    # **Required.**
    # The name of the managed rule group. You use this, along with the
    # vendor name, to identify the rule group.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # The version of the rule group. You can only use a version that is not
    # scheduled for expiration. If you don't provide this, WAF uses the
    # vendor's default version.
    member version_name : ::String, "VersionName"

    define_shape_methods
  end

  class DescribeManagedRuleGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The managed rule group's version.
    member version_name : ::String, "VersionName"

    # The Amazon resource name (ARN) of the Amazon Simple Notification
    # Service SNS topic that's used to provide notification of changes to
    # the managed rule group. You can subscribe to the SNS topic to receive
    # notifications when the managed rule group is modified, such as for new
    # versions and for version expiration. For more information, see the
    # [Amazon Simple Notification Service Developer
    # Guide](https://docs.aws.amazon.com/sns/latest/dg/welcome.html).
    member sns_topic_arn : ::String, "SnsTopicArn"

    # The web ACL capacity units (WCUs) required for this rule group.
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
    member capacity : ::Int64, "Capacity"

    member rules : ::Array(AWS::WAFV2::RuleSummary), "Rules"

    # The label namespace prefix for this rule group. All labels added by
    # rules in this rule group have this prefix.
    #
    # - The syntax for the label namespace prefix for a managed rule group
    #   is the following: `awswaf:managed::`:
    # - When a rule with a label matches a web request, WAF adds the fully
    #   qualified label to the request. A fully qualified label is made up
    #   of the label namespace from the rule group or web ACL where the rule
    #   is defined and the label from the rule, separated by a colon: `:`
    member label_namespace : ::String, "LabelNamespace"

    # The labels that one or more rules in this rule group add to matching
    # web requests. These labels are defined in the `RuleLabels` for a Rule.
    member available_labels : ::Array(AWS::WAFV2::LabelSummary), "AvailableLabels"

    # The labels that one or more rules in this rule group match against in
    # label match statements. These labels are defined in a
    # `LabelMatchStatement` specification, in the Statement definition of a
    # rule.
    member consumed_labels : ::Array(AWS::WAFV2::LabelSummary), "ConsumedLabels"

    define_shape_methods
  end

  # Turns off the use of Amazon Bedrock Guardrails in the AI security
  # managed rule group. The rule group continues to run its own inspections.
  #
  # This is used in the `BedrockGuardrails` setting of
  # `AWSManagedRulesAISecurityRuleSet`.
  #
  # JSON specification: `"Disable": {}`
  class DisableBedrockGuardrails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A WAF feature that is not supported by the CloudFront pricing plan
  # associated with the web ACL.
  class DisallowedFeature
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the disallowed WAF feature.
    member feature : ::String, "Feature"

    # The name of the CloudFront pricing plan required to use the WAF
    # feature.
    member required_pricing_plan : ::String, "RequiredPricingPlan"

    define_shape_methods
  end

  class DisassociateWebACLRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to disassociate from
    # the web ACL.
    #
    # The ARN must be in one of the following formats:
    #
    # - For an Application Load Balancer:
    #   `arn:partition:elasticloadbalancing:region:account-id:loadbalancer/app/load-balancer-name/load-balancer-id`
    # - For an Elastic Load Balancing for Envoy proxy:
    #   `arn:partition:elasticloadbalancing:region:account-id:proxy/proxy-name:proxy-id`
    # - For an Amazon API Gateway REST API:
    #   `arn:partition:apigateway:region::/restapis/api-id/stages/stage-name`
    # - For an AppSync GraphQL API:
    #   `arn:partition:appsync:region:account-id:apis/GraphQLApiId`
    # - For an Amazon Cognito user pool:
    #   `arn:partition:cognito-idp:region:account-id:userpool/user-pool-id`
    # - For an App Runner service:
    #   `arn:partition:apprunner:region:account-id:service/apprunner-service-name/apprunner-service-id`
    # - For an Amazon Web Services Verified Access instance:
    #   `arn:partition:ec2:region:account-id:verified-access-instance/instance-id`
    # - For an Amplify application:
    #   `arn:partition:amplify:region:account-id:apps/app-id`
    # - For an Amazon Web Services Amplify Gen 3 application:
    #   `arn:partition:amplifygen3:region:account-id:app/app-name`
    # - For an Amazon Bedrock AgentCore Gateway:
    #   `arn:partition:bedrock-agentcore:region:account-id:gateway/gateway-id`
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class DisassociateWebACLResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The name of the field in the request payload that contains your
  # customer's email.
  #
  # This data type is used in the `RequestInspectionACFP` data type.
  class EmailField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the email field.
    #
    # How you specify this depends on the request inspection payload type.
    #
    # - For JSON payloads, specify the field name in JSON pointer syntax.
    #   For information about the JSON Pointer syntax, see the Internet
    #   Engineering Task Force (IETF) documentation [JavaScript Object
    #   Notation (JSON) Pointer](https://tools.ietf.org/html/rfc6901). For
    #   example, for the JSON payload `{ "form": { "email": "THE_EMAIL" }
    #   }`, the email field specification is `/form/email`.
    # - For form encoded payload types, use the HTML form names. For
    #   example, for an HTML form with the input element named `email1`, the
    #   email field specification is `email1`.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  # A change to the network attributes of an event actor.
  class EventActorChange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time of the change.
    member change_time : ::Time, "ChangeTime", converter: AWS::JSON::EpochSecondsConverter

    # The client IP address of the event actor after the change.
    member client_ip : ::String, "ClientIp"

    # The TLS fingerprint of the event actor after the change, such as a JA3
    # or JA4 fingerprint.
    member tls_fingerprint : ::String, "TlsFingerprint"

    # The autonomous system number (ASN) that is associated with the client
    # IP address after the change.
    member asn : ::String, "Asn"

    # The name of the organization that owns the ASN after the change.
    member asn_organization : ::String, "AsnOrganization"

    # The country of the client IP address after the change.
    member country : ::String, "Country"

    define_shape_methods
  end

  # The details of an event actor, returned by GetEventActor.
  class EventActorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The latest observed attributes of the event actor.
    member summary : AWS::WAFV2::EventActorDetailSummary, "Summary", required: true

    # The API security events that the event actor is associated with. The
    # list contains up to 20 events.
    member events : ::Array(AWS::WAFV2::RelatedEvent), "Events"

    # The history of changes to the network attributes of the event actor,
    # ordered from oldest to newest. The list contains up to 20 entries.
    member changes : ::Array(AWS::WAFV2::EventActorChange), "Changes"

    define_shape_methods
  end

  # The latest observed attributes of an event actor.
  class EventActorDetailSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the event actor.
    member event_actor_id : ::String, "EventActorId", required: true

    # The client IP address of the event actor.
    member client_ip : ::String, "ClientIp"

    # The TLS fingerprint of the event actor, such as a JA3 or JA4
    # fingerprint.
    member tls_fingerprint : ::String, "TlsFingerprint"

    # The autonomous system number (ASN) that is associated with the client
    # IP address of the event actor.
    member asn : ::String, "Asn"

    # The name of the organization that owns the ASN. For example,
    # `AMAZON-02`.
    member asn_organization : ::String, "AsnOrganization"

    # The country of the client IP address of the event actor.
    member country : ::String, "Country"

    # A hash of the authentication credentials that the client of the event
    # actor provides in the request. These can include a JSON Web Token
    # (JWT), a JSON Web Encryption (JWE) token, an Amazon Web Services
    # Signature Version 4 (SigV4) signature, or basic authentication
    # credentials. You can use the fingerprint to match the same client
    # across events and in your WAF logs.
    member auth_fingerprint : ::String, "AuthFingerprint"

    # The time when WAF first observed the event actor.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A reference to an event actor that is associated with an API security
  # event.
  class EventActorReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the event actor. You provide this to
    # GetEventActor to retrieve the details of the event actor.
    member event_actor_id : ::String, "EventActorId"

    # The observed identifier of the event actor. For example, a client IP
    # address or an authentication fingerprint.
    member event_actor_value : ::String, "EventActorValue"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::EventActorSortBy, EventActorSortBy,
    {EventCount, "EVENT_COUNT", ""},
  )

  # High-level information about an event actor, returned by
  # ListEventActors.
  class EventActorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the event actor. You provide this to
    # GetEventActor to retrieve the details of the event actor.
    member event_actor_id : ::String, "EventActorId", required: true

    # The client IP address of the event actor.
    member client_ip : ::String, "ClientIp"

    # The TLS fingerprint of the event actor, such as a JA3 or JA4
    # fingerprint.
    member tls_fingerprint : ::String, "TlsFingerprint"

    # The autonomous system number (ASN) that is associated with the client
    # IP address of the event actor.
    member asn : ::String, "Asn"

    # The name of the organization that owns the ASN. For example,
    # `AMAZON-02`.
    member asn_organization : ::String, "AsnOrganization"

    # The country of the client IP address of the event actor.
    member country : ::String, "Country"

    # A hash of the authentication credentials that the client of the event
    # actor provides in the request. These can include a JSON Web Token
    # (JWT), a JSON Web Encryption (JWE) token, an Amazon Web Services
    # Signature Version 4 (SigV4) signature, or basic authentication
    # credentials. You can use the fingerprint to match the same client
    # across events and in your WAF logs.
    member auth_fingerprint : ::String, "AuthFingerprint"

    # The time when WAF first observed the event actor.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The number of API security events that the event actor is associated
    # with in the requested time window.
    member event_count : ::Int32, "EventCount", default: 0

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::EventCategory, EventCategory,
    {ApiSecurity, "API_SECURITY", ""},
  )

  # Information about an API security event, returned by ListEvents,
  # ListEventsByWebACL, and GetEvent.
  class EventDetailSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the event. You provide this to GetEvent to
    # retrieve the details of the event.
    member event_id : ::String, "EventId", required: true

    # The current status of the event.
    member event_status : (AWS::WAFV2::EventStatus | ::String), "EventStatus", converter: AWS::WAFV2::Converters::EventStatus

    # The category of the event. The only supported value is `API_SECURITY`.
    member event_category : (AWS::WAFV2::EventCategory | ::String), "EventCategory", converter: AWS::WAFV2::Converters::EventCategory

    # The time when the event started.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when the event was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when the event ended. This is not populated while the event
    # is ongoing.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the protected resource that the
    # event is associated with.
    member resource_arn : ::String, "ResourceArn"

    # The Amazon Resource Name (ARN) of the web ACL that the event is
    # associated with.
    member web_acl_arn : ::String, "WebAclArn"

    # The API security details of the event, such as the label, category,
    # confidence, API patterns, and event actors.
    member api_security_event_detail : AWS::WAFV2::ApiSecurityEventDetail, "ApiSecurityEventDetail"

    define_shape_methods
  end

  # A filter to narrow the events that are returned by ListEvents and
  # ListEventsByWebACL.
  class EventFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field to filter on. Valid values:
    #
    # - `EVENT_CATEGORY` - Filter by event category. The only supported
    #   filter value is `API_SECURITY`.
    # - `RESOURCE_ARN` - Filter by protected resource. The filter values are
    #   the Amazon Resource Name (ARN)s of the protected resources.
    member name : (AWS::WAFV2::EventFilterKey | ::String), "Name", converter: AWS::WAFV2::Converters::EventFilterKey, required: true

    # **Required.**
    # The values to filter on. You can specify up to 10 values.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::EventFilterKey, EventFilterKey,
    {EventCategory, "EVENT_CATEGORY", ""},
    {ResourceArn, "RESOURCE_ARN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::EventIncludeField, EventIncludeField,
    {Timeline, "TIMELINE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::EventSortBy, EventSortBy,
    {StartTime, "START_TIME", ""},
    {EndTime, "END_TIME", ""},
    {Confidence, "CONFIDENCE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::EventStatus, EventStatus,
    {EventStarted, "EVENT_STARTED", ""},
    {EventInProgress, "EVENT_IN_PROGRESS", ""},
    {EventCompleted, "EVENT_COMPLETED", ""},
    {EventEnded, "EVENT_ENDED", ""},
  )

  # A change to the label, confidence, or API patterns of an API security
  # event.
  class EventTimelineEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time of the change.
    member change_time : ::Time, "ChangeTime", converter: AWS::JSON::EpochSecondsConverter

    # The fully qualified name of the label that was assigned to the event
    # at the time of the change.
    member label : ::String, "Label"

    # The confidence level of the event detection at the time of the change:
    # `LOW`, `MEDIUM`, or `HIGH`.
    member confidence : (AWS::WAFV2::Confidence | ::String), "Confidence", converter: AWS::WAFV2::Converters::Confidence

    # The API patterns that the event involved at the time of the change.
    member api_patterns : ::Array(AWS::WAFV2::ApiPattern), "ApiPatterns"

    define_shape_methods
  end

  # Specifies a single rule in a rule group whose action you want to
  # override to `Count`.
  #
  # **Note:**
  #
  # Instead of this option, use `RuleActionOverrides`. It accepts any valid
  # action setting, including `Count`.
  class ExcludedRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the rule whose action you want to override to `Count`.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::FailureReason, FailureReason,
    {TokenMissing, "TOKEN_MISSING", ""},
    {TokenExpired, "TOKEN_EXPIRED", ""},
    {TokenInvalid, "TOKEN_INVALID", ""},
    {TokenDomainMismatch, "TOKEN_DOMAIN_MISMATCH", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::FallbackBehavior, FallbackBehavior,
    {Match, "MATCH", ""},
    {NoMatch, "NO_MATCH", ""},
  )

  # Specifies a web request component to be used in a rule match statement
  # or in a logging configuration.
  #
  # - In a rule statement, this is the part of the web request that you want
  #   WAF to inspect. Include the single `FieldToMatch` type that you want
  #   to inspect, with additional specifications as needed, according to the
  #   type. You specify a single request component in `FieldToMatch` for
  #   each rule statement that requires it. To inspect more than one
  #   component of the web request, create a separate rule statement for
  #   each component. Example JSON for a `QueryString` field to match:
  #   `"FieldToMatch": { "QueryString": {} }` Example JSON for a `Method`
  #   field to match specification: `"FieldToMatch": { "Method": { "Name":
  #   "DELETE" } }`
  # - In a logging configuration, this is used in the `RedactedFields`
  #   property to specify a field to redact from the logging records. For
  #   this use case, note the following: Even though all `FieldToMatch`
  #   settings are available, the only valid settings for field redaction
  #   are `UriPath`, `QueryString`, `SingleHeader`, and `Method`.
  # - In this documentation, the descriptions of the individual fields talk
  #   about specifying the web request component to inspect, but for field
  #   redaction, you are specifying the component type to redact from the
  #   logs.
  # - If you have request sampling enabled, the redacted fields
  #   configuration for logging has no impact on sampling. You can only
  #   exclude fields from request sampling by disabling sampling in the web
  #   ACL visibility configuration or by configuring data protection for the
  #   web ACL.
  class FieldToMatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Inspect a single header. Provide the name of the header to inspect,
    # for example, `User-Agent` or `Referer`. This setting isn't case
    # sensitive.
    #
    # Example JSON: `"SingleHeader": { "Name": "haystack" }`
    #
    # Alternately, you can filter and inspect all headers with the `Headers`
    # `FieldToMatch` setting.
    member single_header : AWS::WAFV2::SingleHeader, "SingleHeader"

    # Inspect a single query argument. Provide the name of the query
    # argument to inspect, such as *UserName* or *SalesRegion*. The name can
    # be up to 30 characters long and isn't case sensitive.
    #
    # Example JSON: `"SingleQueryArgument": { "Name": "myArgument" }`
    member single_query_argument : AWS::WAFV2::SingleQueryArgument, "SingleQueryArgument"

    # Inspect all query arguments.
    member all_query_arguments : AWS::WAFV2::AllQueryArguments, "AllQueryArguments"

    # Inspect the request URI path. This is the part of the web request that
    # identifies a resource, for example, `/images/daily-ad.jpg`.
    member uri_path : AWS::WAFV2::UriPath, "UriPath"

    # Inspect the query string. This is the part of a URL that appears after
    # a `?` character, if any.
    member query_string : AWS::WAFV2::QueryString, "QueryString"

    # Inspect the request body as plain text. The request body immediately
    # follows the request headers. This is the part of a request that
    # contains any additional data that you want to send to your web server
    # as the HTTP request body, such as data from a form.
    #
    # WAF does not support inspecting the entire contents of the web request
    # body if the body exceeds the limit for the resource type. When a web
    # request body is larger than the limit, the underlying host service
    # only forwards the contents that are within the limit to WAF for
    # inspection.
    #
    # - For AppSync, the limit is fixed at 8 KB (8,192 bytes).
    # - For Application Load Balancer, the default limit is 8 KB (8,192
    #   bytes), and you can change the limit in the web ACL
    #   `AssociationConfig`.
    # - For CloudFront, API Gateway, Amazon Cognito, App Runner, Verified
    #   Access, and Elastic Load Balancing for Envoy, the default limit is
    #   16 KB (16,384 bytes), and you can increase the limit for each
    #   resource type in the web ACL `AssociationConfig`, for additional
    #   processing fees.
    # - For Amplify, use the CloudFront limit.
    #
    # For information about how to handle oversized request bodies, see the
    # `Body` object configuration.
    member body : AWS::WAFV2::Body, "Body"

    # Inspect the HTTP method. The method indicates the type of operation
    # that the request is asking the origin to perform.
    member method : AWS::WAFV2::Method, "Method"

    # Inspect the request body as JSON. The request body immediately follows
    # the request headers. This is the part of a request that contains any
    # additional data that you want to send to your web server as the HTTP
    # request body, such as data from a form.
    #
    # WAF does not support inspecting the entire contents of the web request
    # body if the body exceeds the limit for the resource type. When a web
    # request body is larger than the limit, the underlying host service
    # only forwards the contents that are within the limit to WAF for
    # inspection.
    #
    # - For AppSync, the limit is fixed at 8 KB (8,192 bytes).
    # - For Application Load Balancer, the default limit is 8 KB (8,192
    #   bytes), and you can change the limit in the web ACL
    #   `AssociationConfig`.
    # - For CloudFront, API Gateway, Amazon Cognito, App Runner, Verified
    #   Access, and Elastic Load Balancing for Envoy, the default limit is
    #   16 KB (16,384 bytes), and you can increase the limit for each
    #   resource type in the web ACL `AssociationConfig`, for additional
    #   processing fees.
    # - For Amplify, use the CloudFront limit.
    #
    # For information about how to handle oversized request bodies, see the
    # `JsonBody` object configuration.
    member json_body : AWS::WAFV2::JsonBody, "JsonBody"

    # Inspect the request headers. You must configure scope and pattern
    # matching filters in the `Headers` object, to define the set of headers
    # to and the parts of the headers that WAF inspects.
    #
    # Only the first 8 KB (8192 bytes) of a request's headers and only the
    # first 200 headers are forwarded to WAF for inspection by the
    # underlying host service. You must configure how to handle any oversize
    # header content in the `Headers` object. WAF applies the pattern
    # matching filters to the headers that it receives from the underlying
    # host service.
    member headers : AWS::WAFV2::Headers, "Headers"

    # Inspect the request cookies. You must configure scope and pattern
    # matching filters in the `Cookies` object, to define the set of cookies
    # and the parts of the cookies that WAF inspects.
    #
    # Only the first 8 KB (8192 bytes) of a request's cookies and only the
    # first 200 cookies are forwarded to WAF for inspection by the
    # underlying host service. You must configure how to handle any oversize
    # cookie content in the `Cookies` object. WAF applies the pattern
    # matching filters to the cookies that it receives from the underlying
    # host service.
    member cookies : AWS::WAFV2::Cookies, "Cookies"

    # Inspect a string containing the list of the request's header names,
    # ordered as they appear in the web request that WAF receives for
    # inspection. WAF generates the string and then uses that as the field
    # to match component in its inspection. WAF separates the header names
    # in the string using colons and no added spaces, for example
    # `host:user-agent:accept:authorization:referer`.
    member header_order : AWS::WAFV2::HeaderOrder, "HeaderOrder"

    # Available for use with Amazon CloudFront distributions, Application
    # Load Balancers, and Elastic Load Balancing for Envoy proxies. Match
    # against the request's JA3 fingerprint. The JA3 fingerprint is a
    # 32-character hash derived from the TLS Client Hello of an incoming
    # request. This fingerprint serves as a unique identifier for the
    # client's TLS configuration. WAF calculates and logs this fingerprint
    # for each 						request that has enough TLS Client Hello information
    # for the calculation. Almost all web requests include this information.
    #
    # **Note:**
    #
    # You can use this choice with a `ByteMatchStatement`,
    # `RegexMatchStatement`, `RegexPatternSetReferenceStatement`, or
    # `SizeConstraintStatement`. You can't use it with `SqliMatchStatement`
    # or `XssMatchStatement`.
    #
    # You can obtain the JA3 fingerprint for client requests from the web
    # ACL logs. 						If WAF is able to calculate the fingerprint, it
    # includes it in the logs. 						For information about the logging
    # fields, see [Log
    # fields](https://docs.aws.amazon.com/waf/latest/developerguide/logging-fields.html)
    # in the *WAF Developer Guide*.
    #
    # Provide the JA3 fingerprint string from the logs in your string match
    # statement 							specification, to match with any future requests that
    # have the same TLS configuration. To match a group of TLS
    # configurations with a single pattern, use a regex statement.
    member ja3_fingerprint : AWS::WAFV2::JA3Fingerprint, "JA3Fingerprint"

    # Available for use with Amazon CloudFront distributions, Application
    # Load Balancers, and Elastic Load Balancing for Envoy proxies. Match
    # against the request's JA4 fingerprint. The JA4 fingerprint is a
    # 36-character hash derived from the TLS Client Hello of an incoming
    # request. This fingerprint serves as a unique identifier for the
    # client's TLS configuration. WAF calculates and logs this fingerprint
    # for each 						request that has enough TLS Client Hello information
    # for the calculation. Almost all web requests include this information.
    #
    # **Note:**
    #
    # You can use this choice with a `ByteMatchStatement`,
    # `RegexMatchStatement`, `RegexPatternSetReferenceStatement`, or
    # `SizeConstraintStatement`. You can't use it with `SqliMatchStatement`
    # or `XssMatchStatement`.
    #
    # You can obtain the JA4 fingerprint for client requests from the web
    # ACL logs. 						If WAF is able to calculate the fingerprint, it
    # includes it in the logs. 						For information about the logging
    # fields, see [Log
    # fields](https://docs.aws.amazon.com/waf/latest/developerguide/logging-fields.html)
    # in the *WAF Developer Guide*.
    #
    # Provide the JA4 fingerprint string from the logs in your string match
    # statement 							specification, to match with any future requests that
    # have the same TLS configuration. To match a group of TLS
    # configurations with a single pattern, use a regex statement.
    member ja4_fingerprint : AWS::WAFV2::JA4Fingerprint, "JA4Fingerprint"

    # Inspect fragments of the request URI. You must configure scope and
    # pattern matching filters in the `UriFragment` object, to define the
    # fragment of a URI that WAF inspects.
    #
    # Only the first 8 KB (8192 bytes) of a request's URI fragments and only
    # the first 200 URI fragments are forwarded to WAF for inspection by the
    # underlying host service. You must configure how to handle any oversize
    # URI fragment content in the `UriFragment` object. WAF applies the
    # pattern matching filters to the cookies that it receives from the
    # underlying host service.
    member uri_fragment : AWS::WAFV2::UriFragment, "UriFragment"

    define_shape_methods
  end

  # Specifies a field type and keys to protect in stored web request data.
  # This is part of the data protection configuration for a web ACL.
  class FieldToProtect
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the web request component type to protect.
    member field_type : (AWS::WAFV2::FieldToProtectType | ::String), "FieldType", converter: AWS::WAFV2::Converters::FieldToProtectType, required: true

    # Specifies the keys to protect for the specified field type.
    #
    # Required for `SINGLE_HEADER`, `SINGLE_COOKIE`, and
    # `SINGLE_QUERY_ARGUMENT`: provide a non-empty array naming the specific
    # headers, cookies, or query arguments to protect. There is no option to
    # protect all keys of these field types, so enumerate each key you
    # intend to protect.
    #
    # Must be omitted for `QUERY_STRING` and `BODY`: the entire component is
    # protected and these field types take no keys. Supplying `FieldKeys`
    # for them is rejected.
    member field_keys : ::Array(::String), "FieldKeys"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::FieldToProtectType, FieldToProtectType,
    {SingleHeader, "SINGLE_HEADER", ""},
    {SingleCookie, "SINGLE_COOKIE", ""},
    {SingleQueryArgument, "SINGLE_QUERY_ARGUMENT", ""},
    {QueryString, "QUERY_STRING", ""},
    {Body, "BODY", ""},
  )

  # A single logging filter, used in LoggingFilter.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # How to handle logs that satisfy the filter's conditions and
    # requirement.
    member behavior : (AWS::WAFV2::FilterBehavior | ::String), "Behavior", converter: AWS::WAFV2::Converters::FilterBehavior, required: true

    # **Required.**
    # Logic to apply to the filtering conditions. You can specify that, in
    # order to satisfy the filter, a log must match all conditions or must
    # match at least one condition.
    member requirement : (AWS::WAFV2::FilterRequirement | ::String), "Requirement", converter: AWS::WAFV2::Converters::FilterRequirement, required: true

    # **Required.**
    # Match conditions for the filter.
    member conditions : ::Array(AWS::WAFV2::Condition), "Conditions", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::FilterBehavior, FilterBehavior,
    {Keep, "KEEP", ""},
    {Drop, "DROP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::FilterRequirement, FilterRequirement,
    {MeetsAll, "MEETS_ALL", ""},
    {MeetsAny, "MEETS_ANY", ""},
  )

  # Information about the bot filter that was applied to the request. This
  # structure is populated in the response when you filter by bot category,
  # organization, or name.
  class FilterSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The bot category that was used to filter the results. For example,
    # `ai` or `search_engine`.
    member bot_category : ::String, "BotCategory"

    # The bot organization that was used to filter the results. For example,
    # `OpenAI` or `Google`.
    member bot_organization : ::String, "BotOrganization"

    # The bot name that was used to filter the results. For example,
    # `gptbot` or `googlebot`.
    member bot_name : ::String, "BotName"

    define_shape_methods
  end

  # A rule group that's defined for an Firewall Manager WAF policy.
  class FirewallManagerRuleGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the rule group. You cannot change the name of a rule group
    # after you create it.
    member name : ::String, "Name", required: true

    # **Required.**
    # If you define more than one rule group in the first or last Firewall
    # Manager rule groups, WAF evaluates each request against the rule
    # groups in order, starting from the lowest priority setting. The
    # priorities don't need to be consecutive, but they must all be
    # different.
    member priority : ::Int32, "Priority", default: 0, required: true

    # **Required.**
    # The processing guidance for an Firewall Manager rule. This is like a
    # regular rule Statement, but it can only contain a rule group
    # reference.
    member firewall_manager_statement : AWS::WAFV2::FirewallManagerStatement, "FirewallManagerStatement", required: true

    # **Required.**
    # The action to use in the place of the action that results from the
    # rule group evaluation. Set the override action to none to leave the
    # result of the rule group alone. Set it to count to override the result
    # to count only.
    #
    # You can only use this for rule statements that reference a rule group,
    # like `RuleGroupReferenceStatement` and `ManagedRuleGroupStatement`.
    #
    # **Note:**
    #
    # This option is usually set to none. It does not affect how the rules
    # in the rule group are evaluated. If you want the rules in the rule
    # group to only count matches, do not use this and instead use the rule
    # action override option, with `Count` action, in your rule group
    # reference statement settings.
    member override_action : AWS::WAFV2::OverrideAction, "OverrideAction", required: true

    # **Required.**
    # Defines and enables Amazon CloudWatch metrics and web request sample
    # collection.
    member visibility_config : AWS::WAFV2::VisibilityConfig, "VisibilityConfig", required: true

    define_shape_methods
  end

  # The processing guidance for an Firewall Manager rule. This is like a
  # regular rule Statement, but it can only contain a single rule group
  # reference.
  class FirewallManagerStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A statement used by Firewall Manager to run the rules that are defined
    # in a managed rule group. This is managed by Firewall Manager for an
    # Firewall Manager WAF policy.
    member managed_rule_group_statement : AWS::WAFV2::ManagedRuleGroupStatement, "ManagedRuleGroupStatement"

    # A statement used by Firewall Manager to run the rules that are defined
    # in a rule group. This is managed by Firewall Manager for an Firewall
    # Manager WAF policy.
    member rule_group_reference_statement : AWS::WAFV2::RuleGroupReferenceStatement, "RuleGroupReferenceStatement"

    define_shape_methods
  end

  # The configuration for inspecting IP addresses in an HTTP header that you
  # specify, instead of using the IP address that's reported by the web
  # request origin. Commonly, this is the X-Forwarded-For (XFF) header, but
  # you can specify any header name.
  #
  # **Note:**
  #
  # If the specified header isn't present in the request, WAF doesn't apply
  # the rule to the web request at all.
  #
  # This configuration is used for GeoMatchStatement, AsnMatchStatement, and
  # RateBasedStatement. For IPSetReferenceStatement, use
  # IPSetForwardedIPConfig instead.
  #
  # WAF only evaluates the first IP address found in the specified HTTP
  # header.
  class ForwardedIPConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the HTTP header to use for the IP address. For example, to
    # use the X-Forwarded-For (XFF) header, set this to `X-Forwarded-For`.
    #
    # **Note:**
    #
    # If the specified header isn't present in the request, WAF doesn't
    # apply the rule to the web request at all.
    member header_name : ::String, "HeaderName", required: true

    # **Required.**
    # The match status to assign to the web request if the request doesn't
    # have a valid IP address in the specified position.
    #
    # **Note:**
    #
    # If the specified header isn't present in the request, WAF doesn't
    # apply the rule to the web request at all.
    #
    # You can specify the following fallback behaviors:
    #
    # - `MATCH` - Treat the web request as matching the rule statement. WAF
    #   applies the rule action to the request.
    # - `NO_MATCH` - Treat the web request as not matching the rule
    #   statement.
    member fallback_behavior : (AWS::WAFV2::FallbackBehavior | ::String), "FallbackBehavior", converter: AWS::WAFV2::Converters::FallbackBehavior, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::ForwardedIPPosition, ForwardedIPPosition,
    {First, "FIRST", ""},
    {Last, "LAST", ""},
    {Any, "ANY", ""},
  )

  class GenerateMobileSdkReleaseUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The device platform.
    member platform : (AWS::WAFV2::Platform | ::String), "Platform", converter: AWS::WAFV2::Converters::Platform, required: true

    # **Required.**
    # The release version. For the latest available version, specify
    # `LATEST`.
    member release_version : ::String, "ReleaseVersion", required: true

    define_shape_methods
  end

  class GenerateMobileSdkReleaseUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The presigned download URL for the specified SDK release.
    member url : ::String, "Url"

    define_shape_methods
  end

  # A rule statement that labels web requests by country and region and that
  # matches against web requests based on country code. A geo match rule
  # labels every request that it inspects regardless of whether it finds a
  # match.
  #
  # - To manage requests only by country, you can use this statement by
  #   itself and specify the countries that you want to match against in the
  #   `CountryCodes` array.
  # - Otherwise, configure your geo match rule with Count action so that it
  #   only labels requests. Then, add one or more label match rules to run
  #   after the geo match rule and configure them to match against the
  #   geographic labels and handle the requests as needed.
  #
  # WAF labels requests using the alpha-2 country and region codes from the
  # International Organization for Standardization (ISO) 3166 standard. WAF
  # determines the codes using either the IP address in the web request
  # origin or, if you specify it, the address in the geo match
  # `ForwardedIPConfig`.
  #
  # If you use the web request origin, the label formats are
  # `awswaf:clientip:geo:region:-` and `awswaf:clientip:geo:country:`.
  #
  # If you use a forwarded IP address, the label formats are
  # `awswaf:forwardedip:geo:region:-` and `awswaf:forwardedip:geo:country:`.
  #
  # For additional details, see [Geographic match rule
  # statement](https://docs.aws.amazon.com/waf/latest/developerguide/waf-rule-statement-type-geo-match.html)
  # in the [WAF Developer
  # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
  class GeoMatchStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of two-character country codes that you want to match
    # against, for example, `[ "US", "CN" ]`, from the alpha-2 country ISO
    # codes of the ISO 3166 international standard.
    #
    # When you use a geo match statement just for the region and country
    # labels that it adds to requests, you still have to supply a country
    # code for the rule to evaluate. In this case, you configure the rule to
    # only count matching requests, but it will still generate logging and
    # count metrics for any matches. You can reduce the logging and metrics
    # that the rule produces by specifying a country that's unlikely to be a
    # source of traffic to your site.
    member country_codes : ::Array((AWS::WAFV2::CountryCode | ::String)), "CountryCodes", converter: ::JSON::ArrayConverter(AWS::WAFV2::Converters::CountryCode)

    # The configuration for inspecting IP addresses in an HTTP header that
    # you specify, instead of using the IP address that's reported by the
    # web request origin. Commonly, this is the X-Forwarded-For (XFF)
    # header, but you can specify any header name.
    #
    # **Note:**
    #
    # If the specified header isn't present in the request, WAF doesn't
    # apply the rule to the web request at all.
    member forwarded_ip_config : AWS::WAFV2::ForwardedIPConfig, "ForwardedIPConfig"

    define_shape_methods
  end

  class GetDecryptedAPIKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # The encrypted API key.
    member api_key : ::String, "APIKey", required: true

    define_shape_methods
  end

  class GetDecryptedAPIKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token domains that are defined in this API key.
    member token_domains : ::Array(::String), "TokenDomains"

    # The date and time that the key was created.
    member creation_timestamp : ::Time, "CreationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetEventActorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # The unique identifier of the event actor. WAF returns the event actor
    # ID in the event details of ListEvents, ListEventsByWebACL, and
    # GetEvent, and in the response to ListEventActors.
    member event_actor_id : ::String, "EventActorId", required: true

    define_shape_methods
  end

  class GetEventActorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the event actor.
    member event_actor : AWS::WAFV2::EventActorDetail, "EventActor"

    define_shape_methods
  end

  class GetEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # The unique identifier of the event. WAF returns the event ID in the
    # responses to ListEvents and ListEventsByWebACL.
    member event_id : ::String, "EventId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the web ACL that the event is
    # associated with.
    member web_acl_arn : ::String, "WebAclArn", required: true

    define_shape_methods
  end

  class GetEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the event.
    member event : AWS::WAFV2::EventDetailSummary, "Event"

    define_shape_methods
  end

  class GetIPSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the IP set. You cannot change the name of an `IPSet` after
    # you create it.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # A unique identifier for the set. This ID is returned in the responses
    # to create and list commands. You provide it to operations like update
    # and delete.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class GetIPSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member ip_set : AWS::WAFV2::IPSet, "IPSet"

    # A token used for optimistic locking. WAF returns a token to your `get`
    # and `list` requests, to mark the state of the entity at the time of
    # the request. To make changes to the entity associated with the token,
    # you provide the token to operations like `update` and `delete`. WAF
    # uses the token to ensure that no changes have been made to the entity
    # since you last retrieved it. If a change has been made, the update
    # fails with a `WAFOptimisticLockException`. If this happens, perform
    # another `get`, and use the new token returned by that operation.
    member lock_token : ::String, "LockToken"

    define_shape_methods
  end

  class GetLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the web ACL for which you want to
    # get the LoggingConfiguration.
    member resource_arn : ::String, "ResourceArn", required: true

    # Used to distinguish between various logging options. Currently, there
    # is one option.
    #
    # Default: `WAF_LOGS`
    member log_type : (AWS::WAFV2::LogType | ::String), "LogType", converter: AWS::WAFV2::Converters::LogType

    # The owner of the logging configuration, which must be set to
    # `CUSTOMER` for the configurations that you manage.
    #
    # The log scope `SECURITY_LAKE` indicates a configuration that is
    # managed through Amazon Security Lake. You can use Security Lake to
    # collect log and event data from various sources for normalization,
    # analysis, and management. For information, see [Collecting data from
    # Amazon Web Services
    # services](https://docs.aws.amazon.com/security-lake/latest/userguide/internal-sources.html)
    # in the *Amazon Security Lake user guide*.
    #
    # The log scope `CLOUDWATCH_TELEMETRY_RULE_MANAGED` indicates a
    # configuration that is managed through Amazon CloudWatch Logs for
    # telemetry data collection and analysis. For information, see [What is
    # Amazon CloudWatch Logs
    # ?](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/WhatIsCloudWatchLogs.html)
    # in the *Amazon CloudWatch Logs user guide*.
    #
    # Default: `CUSTOMER`
    member log_scope : (AWS::WAFV2::LogScope | ::String), "LogScope", converter: AWS::WAFV2::Converters::LogScope

    define_shape_methods
  end

  class GetLoggingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The LoggingConfiguration for the specified web ACL.
    member logging_configuration : AWS::WAFV2::LoggingConfiguration, "LoggingConfiguration"

    define_shape_methods
  end

  class GetManagedRuleSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the managed rule set. You use this, along with the rule
    # set ID, to identify the rule set.
    #
    # This name is assigned to the corresponding managed rule group, which
    # your customers can access and use.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # A unique identifier for the managed rule set. The ID is returned in
    # the responses to commands like `list`. You provide it to operations
    # like `get` and `update`.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class GetManagedRuleSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The managed rule set that you requested.
    member managed_rule_set : AWS::WAFV2::ManagedRuleSet, "ManagedRuleSet"

    # A token used for optimistic locking. WAF returns a token to your `get`
    # and `list` requests, to mark the state of the entity at the time of
    # the request. To make changes to the entity associated with the token,
    # you provide the token to operations like `update` and `delete`. WAF
    # uses the token to ensure that no changes have been made to the entity
    # since you last retrieved it. If a change has been made, the update
    # fails with a `WAFOptimisticLockException`. If this happens, perform
    # another `get`, and use the new token returned by that operation.
    member lock_token : ::String, "LockToken"

    define_shape_methods
  end

  class GetMobileSdkReleaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The device platform.
    member platform : (AWS::WAFV2::Platform | ::String), "Platform", converter: AWS::WAFV2::Converters::Platform, required: true

    # **Required.**
    # The release version. For the latest available version, specify
    # `LATEST`.
    member release_version : ::String, "ReleaseVersion", required: true

    define_shape_methods
  end

  class GetMobileSdkReleaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information for a specified SDK release, including release notes and
    # tags.
    member mobile_sdk_release : AWS::WAFV2::MobileSdkRelease, "MobileSdkRelease"

    define_shape_methods
  end

  class GetPermissionPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the rule group for which you want to
    # get the policy.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class GetPermissionPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IAM policy that is attached to the specified rule group.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  class GetRateBasedStatementManagedKeysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # The name of the web ACL. You cannot change the name of a web ACL after
    # you create it.
    member web_acl_name : ::String, "WebACLName", required: true

    # **Required.**
    # The unique identifier for the web ACL. This ID is returned in the
    # responses to create and list commands. You provide it to operations
    # like update and delete.
    member web_acl_id : ::String, "WebACLId", required: true

    # The name of the rule group reference statement in your web ACL. This
    # is required only when you have the rate-based rule nested inside a
    # rule group.
    member rule_group_rule_name : ::String, "RuleGroupRuleName"

    # **Required.**
    # The name of the rate-based rule to get the keys for. If you have the
    # rule defined inside a rule group that you're using in your web ACL,
    # also provide the name of the rule group reference statement in the
    # request parameter `RuleGroupRuleName`.
    member rule_name : ::String, "RuleName", required: true

    define_shape_methods
  end

  class GetRateBasedStatementManagedKeysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The keys that are of Internet Protocol version 4 (IPv4).
    member managed_keys_ipv4 : AWS::WAFV2::RateBasedStatementManagedKeysIPSet, "ManagedKeysIPV4"

    # The keys that are of Internet Protocol version 6 (IPv6).
    member managed_keys_ipv6 : AWS::WAFV2::RateBasedStatementManagedKeysIPSet, "ManagedKeysIPV6"

    define_shape_methods
  end

  class GetRegexPatternSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the set. You cannot change the name after you create the
    # set.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # A unique identifier for the set. This ID is returned in the responses
    # to create and list commands. You provide it to operations like update
    # and delete.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class GetRegexPatternSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member regex_pattern_set : AWS::WAFV2::RegexPatternSet, "RegexPatternSet"

    # A token used for optimistic locking. WAF returns a token to your `get`
    # and `list` requests, to mark the state of the entity at the time of
    # the request. To make changes to the entity associated with the token,
    # you provide the token to operations like `update` and `delete`. WAF
    # uses the token to ensure that no changes have been made to the entity
    # since you last retrieved it. If a change has been made, the update
    # fails with a `WAFOptimisticLockException`. If this happens, perform
    # another `get`, and use the new token returned by that operation.
    member lock_token : ::String, "LockToken"

    define_shape_methods
  end

  class GetRevenueStatisticsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # `TOP_SOURCES_BY_REVENUE` ranks revenue from AI bot traffic, grouped by
    # the dimension you specify in the `GroupBy` parameter (`NAME`,
    # `CATEGORY`, `INTENT`, `ORGANIZATION`, or `WEBACL`); `GroupBy` is
    # required for this statistic type. `TOP_PATHS_BY_REVENUE` ranks revenue
    # by path.
    member statistic_type : (AWS::WAFV2::RankingStatisticType | ::String), "StatisticType", converter: AWS::WAFV2::Converters::RankingStatisticType, required: true

    # **Required.**
    # The time range for the query. Specify start and end timestamps.
    member time_window : AWS::WAFV2::TimeWindow, "TimeWindow", required: true

    # **Required.**
    # Specifies whether this is for a Amazon CloudFront distribution
    # (`CLOUDFRONT`) or for a regional application (`REGIONAL`).
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # The currency for the revenue amounts in the response.
    member currency : (AWS::WAFV2::Currency | ::String), "Currency", converter: AWS::WAFV2::Converters::Currency, required: true

    # The dimension to group results by: `NAME`, `CATEGORY`, `INTENT`,
    # `ORGANIZATION`, or `WEBACL`. Required when `StatisticType` is
    # `TOP_SOURCES_BY_REVENUE`. Not required for `TOP_PATHS_BY_REVENUE`,
    # where results are grouped by content path. If `StatisticType` is
    # `TOP_SOURCES_BY_REVENUE` and `GroupBy` is omitted, the request is
    # rejected with a `WAFInvalidParameterException`.
    member group_by : (AWS::WAFV2::GroupByType | ::String), "GroupBy", converter: AWS::WAFV2::Converters::GroupByType

    # Optional filters to narrow the results.
    member filters : ::Array(AWS::WAFV2::MonetizationFilter), "Filters"

    # When you get a paginated response, this marker indicates that
    # additional results are available. Use it in a subsequent request to
    # retrieve the next page of results.
    member next_marker : ::String, "NextMarker"

    # The maximum number of results to return.
    member limit : ::Int32, "Limit"

    # The field to sort results by: `REVENUE`, `PERCENTAGE`, or `NAME`.
    member sort_by : (AWS::WAFV2::RankingSortBy | ::String), "SortBy", converter: AWS::WAFV2::Converters::RankingSortBy

    # The sort order: `ASC` for ascending or `DESC` for descending.
    member sort_order : (AWS::WAFV2::SortOrder | ::String), "SortOrder", converter: AWS::WAFV2::Converters::SortOrder

    define_shape_methods
  end

  class GetRevenueStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Statistics for top revenue sources (AI bots). Populated when
    # `StatisticType` is `TOP_SOURCES_BY_REVENUE`.
    member source_statistics : ::Array(AWS::WAFV2::SourceStatistics), "SourceStatistics"

    # Statistics for top revenue paths. Populated when `StatisticType` is
    # `TOP_PATHS_BY_REVENUE`.
    member revenue_path_statistics : ::Array(AWS::WAFV2::RevenuePathStatistics), "RevenuePathStatistics"

    # When you get a paginated response, this marker indicates that
    # additional results are available.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class GetRevenueStatisticsSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time range for the revenue summary query. Specify start and end
    # timestamps.
    member time_window : AWS::WAFV2::TimeWindow, "TimeWindow", required: true

    # **Required.**
    # Specifies whether this is for a Amazon CloudFront distribution
    # (`CLOUDFRONT`) or for a regional application (`REGIONAL`). AI bot
    # monetization is only available for `CLOUDFRONT` scope.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # The currency for the revenue amounts in the response. Currently only
    # `USDC` is supported.
    member currency : (AWS::WAFV2::Currency | ::String), "Currency", converter: AWS::WAFV2::Converters::Currency, required: true

    # Optional filters to narrow the results. You can filter by source name,
    # category, organization, intent, verified status, content path, web ACL
    # ARN, or currency mode.
    member filters : ::Array(AWS::WAFV2::MonetizationFilter), "Filters"

    define_shape_methods
  end

  class GetRevenueStatisticsSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The revenue breakdown summary for the specified time window and
    # filters.
    member revenue_breakdown : AWS::WAFV2::RevenueBreakdown, "RevenueBreakdown"

    define_shape_methods
  end

  class GetRevenueStatisticsTimeSeriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of time series data to retrieve: `DATE_HISTOGRAM` for revenue
    # over time, or `PAYMENT_TRAFFIC` for payment traffic patterns.
    member statistic_type : (AWS::WAFV2::TimeSeriesStatisticType | ::String), "StatisticType", converter: AWS::WAFV2::Converters::TimeSeriesStatisticType, required: true

    # **Required.**
    # The time range for the query. Specify start and end timestamps.
    member time_window : AWS::WAFV2::TimeWindow, "TimeWindow", required: true

    # **Required.**
    # Specifies whether this is for a Amazon CloudFront distribution
    # (`CLOUDFRONT`) or for a regional application (`REGIONAL`).
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # The time interval for aggregating data points: `MINUTELY`,
    # `FIVE_MINUTELY`, `HOURLY`, or `DAILY`.
    member interval : (AWS::WAFV2::IntervalType | ::String), "Interval", converter: AWS::WAFV2::Converters::IntervalType, required: true

    # **Required.**
    # The currency for the amounts in the response.
    member currency : (AWS::WAFV2::Currency | ::String), "Currency", converter: AWS::WAFV2::Converters::Currency, required: true

    # The dimension to group results by.
    member group_by : (AWS::WAFV2::GroupByType | ::String), "GroupBy", converter: AWS::WAFV2::Converters::GroupByType

    # Optional filters to narrow the results.
    member filters : ::Array(AWS::WAFV2::MonetizationFilter), "Filters"

    # The maximum number of data points to return. Minimum: 1. Maximum:
    # 10000.
    member limit : ::Int32, "Limit"

    # When you get a paginated response, this marker indicates that
    # additional results are available.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class GetRevenueStatisticsTimeSeriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of time series data points.
    member data_points : ::Array(AWS::WAFV2::DataPointEntry), "DataPoints"

    # When you get a paginated response, this marker indicates that
    # additional results are available.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class GetRuleGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the rule group. You cannot change the name of a rule group
    # after you create it.
    member name : ::String, "Name"

    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope

    # A unique identifier for the rule group. This ID is returned in the
    # responses to create and list commands. You provide it to operations
    # like update and delete.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the entity.
    member arn : ::String, "ARN"

    define_shape_methods
  end

  class GetRuleGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member rule_group : AWS::WAFV2::RuleGroup, "RuleGroup"

    # A token used for optimistic locking. WAF returns a token to your `get`
    # and `list` requests, to mark the state of the entity at the time of
    # the request. To make changes to the entity associated with the token,
    # you provide the token to operations like `update` and `delete`. WAF
    # uses the token to ensure that no changes have been made to the entity
    # since you last retrieved it. If a change has been made, the update
    # fails with a `WAFOptimisticLockException`. If this happens, perform
    # another `get`, and use the new token returned by that operation.
    member lock_token : ::String, "LockToken"

    define_shape_methods
  end

  class GetSampledRequestsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon resource name (ARN) of the `WebACL` for which you want a
    # sample of requests.
    member web_acl_arn : ::String, "WebAclArn", required: true

    # **Required.**
    # The metric name assigned to the `Rule` or `RuleGroup` dimension for
    # which you want a sample of requests.
    member rule_metric_name : ::String, "RuleMetricName", required: true

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # The start date and time and the end date and time of the range for
    # which you want `GetSampledRequests` to return a sample of requests.
    # You must specify the times in Coordinated Universal Time (UTC) format.
    # UTC format includes the special designator, `Z`. For example,
    # `"2016-09-27T14:50Z"`. You can specify any time range in the previous
    # three hours. If you specify a start time that's earlier than three
    # hours ago, WAF sets it to three hours ago.
    member time_window : AWS::WAFV2::TimeWindow, "TimeWindow", required: true

    # **Required.**
    # The number of requests that you want WAF to return from among the
    # first 5,000 requests that your Amazon Web Services resource received
    # during the time range. If your resource received fewer requests than
    # the value of `MaxItems`, `GetSampledRequests` returns information
    # about all of them.
    member max_items : ::Int64, "MaxItems", required: true

    define_shape_methods
  end

  class GetSampledRequestsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A complex type that contains detailed information about each of the
    # requests in the sample.
    member sampled_requests : ::Array(AWS::WAFV2::SampledHTTPRequest), "SampledRequests"

    # The total number of requests from which `GetSampledRequests` got a
    # sample of `MaxItems` requests. If `PopulationSize` is less than
    # `MaxItems`, the sample includes every request that your Amazon Web
    # Services resource received during the specified time range.
    member population_size : ::Int64, "PopulationSize", default: 0_i64

    # Usually, `TimeWindow` is the time range that you specified in the
    # `GetSampledRequests` request. However, if your Amazon Web Services
    # resource received more than 5,000 requests during the time range that
    # you specified in the request, `GetSampledRequests` returns the time
    # range for the first 5,000 requests. Times are in Coordinated Universal
    # Time (UTC) format.
    member time_window : AWS::WAFV2::TimeWindow, "TimeWindow"

    define_shape_methods
  end

  class GetTopPathStatisticsByTrafficRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the web ACL for which you want to
    # retrieve path statistics.
    member web_acl_arn : ::String, "WebAclArn", required: true

    # **Required.**
    # Specifies whether the web ACL is for an Amazon Web Services CloudFront
    # distribution or for a regional application. A regional application can
    # be an Application Load Balancer, an Elastic Load Balancing for Envoy
    # proxy, an AppSync GraphQL API, an Amazon Cognito user pool, an Amazon
    # Web Services App Runner service, or an Amazon Web Services Verified
    # Access instance.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # A URI path prefix to filter the results. When you specify this
    # parameter, the operation returns statistics for individual URIs within
    # the specified path prefix. For example, if you specify `/api`, the
    # response includes statistics for paths like `/api/v1/users` and
    # `/api/v2/orders`. If you don't specify this parameter, the operation
    # returns top-level path statistics.
    member uri_path_prefix : ::String, "UriPathPrefix"

    # **Required.**
    # The time window for which you want to retrieve path statistics. The
    # time window must be within the data retention period for your web ACL.
    member time_window : AWS::WAFV2::TimeWindow, "TimeWindow", required: true

    # Filters the results to include only traffic from bots in the specified
    # category. For example, you can filter by `ai` to see only AI crawler
    # traffic, or `search_engine` to see only search engine bot traffic.
    # When you apply this filter, the `Source` field is populated in the
    # response.
    member bot_category : ::String, "BotCategory"

    # Filters the results to include only traffic from bots belonging to the
    # specified organization. For example, you can filter by `openai` or
    # `google`. When you apply this filter, the `Source` field is populated
    # in the response.
    member bot_organization : ::String, "BotOrganization"

    # Filters the results to include only traffic from the specified bot.
    # For example, you can filter by `gptbot` or `googlebot`. When you apply
    # this filter, the `Source` field is populated in the response.
    member bot_name : ::String, "BotName"

    # **Required.**
    # The maximum number of path statistics to return. Valid values are 1 to
    # 100.
    member limit : ::Int32, "Limit", required: true

    # **Required.**
    # The maximum number of top bots to include in the statistics for each
    # path. Valid values are 1 to 10.
    member number_of_top_traffic_bots_per_path : ::Int32, "NumberOfTopTrafficBotsPerPath", required: true

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class GetTopPathStatisticsByTrafficResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of path statistics, ordered by request count. Each entry
    # includes the path, request count, percentage of total traffic, and the
    # top bots accessing that path.
    member path_statistics : ::Array(AWS::WAFV2::PathStatistics), "PathStatistics", required: true

    # **Required.**
    # The total number of requests that match the query criteria within the
    # specified time window.
    member total_request_count : ::Int64, "TotalRequestCount", default: 0_i64, required: true

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    # Category-level aggregations for visualizing bot category to path
    # relationships. This field is only populated when no bot filters are
    # applied to the request. Each entry includes the bot category and the
    # paths accessed by bots in that category.
    member top_categories : ::Array(AWS::WAFV2::PathStatistics), "TopCategories"

    define_shape_methods
  end

  class GetWebACLForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource whose web ACL you want
    # to retrieve.
    #
    # The ARN must be in one of the following formats:
    #
    # - For an Application Load Balancer:
    #   `arn:partition:elasticloadbalancing:region:account-id:loadbalancer/app/load-balancer-name/load-balancer-id`
    # - For an Elastic Load Balancing for Envoy proxy:
    #   `arn:partition:elasticloadbalancing:region:account-id:proxy/proxy-name:proxy-id`
    # - For an Amazon API Gateway REST API:
    #   `arn:partition:apigateway:region::/restapis/api-id/stages/stage-name`
    # - For an AppSync GraphQL API:
    #   `arn:partition:appsync:region:account-id:apis/GraphQLApiId`
    # - For an Amazon Cognito user pool:
    #   `arn:partition:cognito-idp:region:account-id:userpool/user-pool-id`
    # - For an App Runner service:
    #   `arn:partition:apprunner:region:account-id:service/apprunner-service-name/apprunner-service-id`
    # - For an Amazon Web Services Verified Access instance:
    #   `arn:partition:ec2:region:account-id:verified-access-instance/instance-id`
    # - For an Amplify application:
    #   `arn:partition:amplify:region:account-id:apps/app-id`
    # - For an Amazon Web Services Amplify Gen 3 application:
    #   `arn:partition:amplifygen3:region:account-id:app/app-name`
    # - For an Amazon Bedrock AgentCore Gateway:
    #   `arn:partition:bedrock-agentcore:region:account-id:gateway/gateway-id`
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class GetWebACLForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The web ACL that is associated with the resource. If there is no
    # associated resource, WAF returns a null web ACL.
    member web_acl : AWS::WAFV2::WebACL, "WebACL"

    define_shape_methods
  end

  class GetWebACLRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the web ACL. You cannot change the name of a web ACL after
    # you create it.
    member name : ::String, "Name"

    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope

    # The unique identifier for the web ACL. This ID is returned in the
    # responses to create and list commands. You provide it to operations
    # like update and delete.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the web ACL that you want to
    # retrieve.
    member arn : ::String, "ARN"

    define_shape_methods
  end

  class GetWebACLResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The web ACL specification. You can modify the settings in this web ACL
    # and use it to update this web ACL or create a new one.
    member web_acl : AWS::WAFV2::WebACL, "WebACL"

    # A token used for optimistic locking. WAF returns a token to your `get`
    # and `list` requests, to mark the state of the entity at the time of
    # the request. To make changes to the entity associated with the token,
    # you provide the token to operations like `update` and `delete`. WAF
    # uses the token to ensure that no changes have been made to the entity
    # since you last retrieved it. If a change has been made, the update
    # fails with a `WAFOptimisticLockException`. If this happens, perform
    # another `get`, and use the new token returned by that operation.
    member lock_token : ::String, "LockToken"

    # The URL to use in SDK integrations with Amazon Web Services managed
    # rule groups. For example, you can use the integration SDKs with the
    # account takeover prevention managed rule group
    # `AWSManagedRulesATPRuleSet` and the account creation fraud prevention
    # managed rule group `AWSManagedRulesACFPRuleSet`. This is only
    # populated if you are using a rule group in your web ACL that
    # integrates with your applications in this way. For more information,
    # see [WAF client application
    # integration](https://docs.aws.amazon.com/waf/latest/developerguide/waf-application-integration.html)
    # in the *WAF Developer Guide*.
    member application_integration_url : ::String, "ApplicationIntegrationURL"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::GroupByType, GroupByType,
    {Name, "NAME", ""},
    {Category, "CATEGORY", ""},
    {Intent, "INTENT", ""},
    {Organization, "ORGANIZATION", ""},
    {Webacl, "WEBACL", ""},
  )

  # Part of the response from GetSampledRequests. This is a complex type
  # that appears as `Headers` in the response syntax. `HTTPHeader` contains
  # the names and values of all of the headers that appear in one of the web
  # requests.
  class HTTPHeader
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the HTTP header.
    member name : ::String, "Name"

    # The value of the HTTP header.
    member value : ::String, "Value"

    define_shape_methods
  end

  # Part of the response from GetSampledRequests. This is a complex type
  # that appears as `Request` in the response syntax. `HTTPRequest` contains
  # information about one of the web requests.
  class HTTPRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IP address that the request originated from. If the web ACL is
    # associated with a CloudFront distribution, this is the value of one of
    # the following fields in CloudFront access logs:
    #
    # - `c-ip`, if the viewer did not use an HTTP proxy or a load balancer
    #   to send the request
    # - `x-forwarded-for`, if the viewer did use an HTTP proxy or a load
    #   balancer to send the request
    member client_ip : ::String, "ClientIP"

    # The two-letter country code for the country that the request
    # originated from. For a current list of country codes, see the
    # Wikipedia entry [ISO 3166-1
    # alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2).
    member country : ::String, "Country"

    # The URI path of the request, which identifies the resource, for
    # example, `/images/daily-ad.jpg`.
    member uri : ::String, "URI"

    # The HTTP method specified in the sampled web request.
    member method : ::String, "Method"

    # The HTTP version specified in the sampled web request, for example,
    # `HTTP/1.1`.
    member http_version : ::String, "HTTPVersion"

    # A complex type that contains the name and value for each header in the
    # sampled web request.
    member headers : ::Array(AWS::WAFV2::HTTPHeader), "Headers"

    define_shape_methods
  end

  # The filter to use to identify the subset of headers to inspect in a web
  # request.
  #
  # You must specify exactly one setting: either `All`, `IncludedHeaders`,
  # or `ExcludedHeaders`.
  #
  # Example JSON: `"MatchPattern": { "ExcludedHeaders": [ "KeyToExclude1",
  # "KeyToExclude2" ] }`
  class HeaderMatchPattern
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Inspect all headers.
    member all : AWS::WAFV2::All, "All"

    # Inspect only the headers that have a key that matches one of the
    # strings specified here.
    member included_headers : ::Array(::String), "IncludedHeaders"

    # Inspect only the headers whose keys don't match any of the strings
    # specified here.
    member excluded_headers : ::Array(::String), "ExcludedHeaders"

    define_shape_methods
  end

  # Inspect a string containing the list of the request's header names,
  # ordered as they appear in the web request that WAF receives for
  # inspection. WAF generates the string and then uses that as the field to
  # match component in its inspection. WAF separates the header names in the
  # string using colons and no added spaces, for example
  # `host:user-agent:accept:authorization:referer`.
  class HeaderOrder
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # What WAF should do if the headers determined by your match scope are
    # more numerous or larger than WAF can inspect. WAF does not support
    # inspecting the entire contents of request headers when they exceed 8
    # KB (8192 bytes) or 200 total headers. The underlying host service
    # forwards a maximum of 200 headers and at most 8 KB of header contents
    # to WAF.
    #
    # The options for oversize handling are the following:
    #
    # - `CONTINUE` - Inspect the available headers normally, according to
    #   the rule inspection criteria.
    # - `MATCH` - Treat the web request as matching the rule statement. WAF
    #   applies the rule action to the request.
    # - `NO_MATCH` - Treat the web request as not matching the rule
    #   statement.
    member oversize_handling : (AWS::WAFV2::OversizeHandling | ::String), "OversizeHandling", converter: AWS::WAFV2::Converters::OversizeHandling, required: true

    define_shape_methods
  end

  # Inspect all headers in the web request. You can specify the parts of the
  # headers to inspect and you can narrow the set of headers to inspect by
  # including or excluding specific keys.
  #
  # This is used to indicate the web request component to inspect, in the
  # FieldToMatch specification.
  #
  # If you want to inspect just the value of a single header, use the
  # `SingleHeader` `FieldToMatch` setting instead.
  #
  # Example JSON: `"Headers": { "MatchPattern": { "All": {} }, "MatchScope":
  # "KEY", "OversizeHandling": "MATCH" }`
  class Headers
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The filter to use to identify the subset of headers to inspect in a
    # web request.
    #
    # You must specify exactly one setting: either `All`, `IncludedHeaders`,
    # or `ExcludedHeaders`.
    #
    # Example JSON: `"MatchPattern": { "ExcludedHeaders": [ "KeyToExclude1",
    # "KeyToExclude2" ] }`
    member match_pattern : AWS::WAFV2::HeaderMatchPattern, "MatchPattern", required: true

    # **Required.**
    # The parts of the headers to match with the rule inspection criteria.
    # If you specify `ALL`, WAF inspects both keys and values.
    #
    # `All` does not require a match to be found in the keys and a match to
    # be found in the values. It requires a match to be found in the keys or
    # the values or both. To require a match in the keys and in the values,
    # use a logical `AND` statement to combine two match rules, one that
    # inspects the keys and another that inspects the values.
    member match_scope : (AWS::WAFV2::MapMatchScope | ::String), "MatchScope", converter: AWS::WAFV2::Converters::MapMatchScope, required: true

    # **Required.**
    # What WAF should do if the headers determined by your match scope are
    # more numerous or larger than WAF can inspect. WAF does not support
    # inspecting the entire contents of request headers when they exceed 8
    # KB (8192 bytes) or 200 total headers. The underlying host service
    # forwards a maximum of 200 headers and at most 8 KB of header contents
    # to WAF.
    #
    # The options for oversize handling are the following:
    #
    # - `CONTINUE` - Inspect the available headers normally, according to
    #   the rule inspection criteria.
    # - `MATCH` - Treat the web request as matching the rule statement. WAF
    #   applies the rule action to the request.
    # - `NO_MATCH` - Treat the web request as not matching the rule
    #   statement.
    member oversize_handling : (AWS::WAFV2::OversizeHandling | ::String), "OversizeHandling", converter: AWS::WAFV2::Converters::OversizeHandling, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::IPAddressVersion, IPAddressVersion,
    {Ipv4, "IPV4", ""},
    {Ipv6, "IPV6", ""},
  )

  # Contains zero or more IP addresses or blocks of IP addresses specified
  # in Classless Inter-Domain Routing (CIDR) notation. WAF supports all IPv4
  # and IPv6 CIDR ranges except for /0. For information about CIDR notation,
  # see the Wikipedia entry [Classless Inter-Domain
  # Routing](https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing).
  #
  # WAF assigns an ARN to each `IPSet` that you create. To use an IP set in
  # a rule, you provide the ARN to the Rule statement
  # IPSetReferenceStatement.
  class IPSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the IP set. You cannot change the name of an `IPSet` after
    # you create it.
    member name : ::String, "Name", required: true

    # **Required.**
    # A unique identifier for the set. This ID is returned in the responses
    # to create and list commands. You provide it to operations like update
    # and delete.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the entity.
    member arn : ::String, "ARN", required: true

    # **Required.**
    # The version of the IP addresses, either `IPV4` or `IPV6`.
    member ip_address_version : (AWS::WAFV2::IPAddressVersion | ::String), "IPAddressVersion", converter: AWS::WAFV2::Converters::IPAddressVersion, required: true

    # **Required.**
    # Contains an array of strings that specifies zero or more IP addresses
    # or blocks of IP addresses that you want WAF to inspect for in incoming
    # requests. All addresses must be specified using Classless Inter-Domain
    # Routing (CIDR) notation. WAF supports all IPv4 and IPv6 CIDR ranges
    # except for `/0`.
    #
    # Example address strings:
    #
    # - For requests that originated from the IP address 192.0.2.44, specify
    #   `192.0.2.44/32`.
    # - For requests that originated from IP addresses from 192.0.2.0 to
    #   192.0.2.255, specify `192.0.2.0/24`.
    # - For requests that originated from the IP address
    #   1111:0000:0000:0000:0000:0000:0000:0111, specify
    #   `1111:0000:0000:0000:0000:0000:0000:0111/128`.
    # - For requests that originated from IP addresses
    #   1111:0000:0000:0000:0000:0000:0000:0000 to
    #   1111:0000:0000:0000:ffff:ffff:ffff:ffff, specify
    #   `1111:0000:0000:0000:0000:0000:0000:0000/64`.
    #
    # For more information about CIDR notation, see the Wikipedia entry
    # [Classless Inter-Domain
    # Routing](https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing).
    #
    # Example JSON `Addresses` specifications:
    #
    # - Empty array: `"Addresses": []`
    # - Array with one address: `"Addresses": ["192.0.2.44/32"]`
    # - Array with three addresses: `"Addresses": ["192.0.2.44/32",
    #   "192.0.2.0/24", "192.0.0.0/16"]`
    # - INVALID specification: `"Addresses": [""]` INVALID
    member addresses : ::Array(::String), "Addresses", required: true

    # A description of the IP set that helps with identification.
    member description : ::String, "Description"

    define_shape_methods
  end

  # The configuration for inspecting IP addresses in an HTTP header that you
  # specify, instead of using the IP address that's reported by the web
  # request origin. Commonly, this is the X-Forwarded-For (XFF) header, but
  # you can specify any header name.
  #
  # **Note:**
  #
  # If the specified header isn't present in the request, WAF doesn't apply
  # the rule to the web request at all.
  #
  # This configuration is used only for IPSetReferenceStatement. For
  # GeoMatchStatement and RateBasedStatement, use ForwardedIPConfig instead.
  class IPSetForwardedIPConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the HTTP header to use for the IP address. For example, to
    # use the X-Forwarded-For (XFF) header, set this to `X-Forwarded-For`.
    #
    # **Note:**
    #
    # If the specified header isn't present in the request, WAF doesn't
    # apply the rule to the web request at all.
    member header_name : ::String, "HeaderName", required: true

    # **Required.**
    # The match status to assign to the web request if the request doesn't
    # have a valid IP address in the specified position.
    #
    # **Note:**
    #
    # If the specified header isn't present in the request, WAF doesn't
    # apply the rule to the web request at all.
    #
    # You can specify the following fallback behaviors:
    #
    # - `MATCH` - Treat the web request as matching the rule statement. WAF
    #   applies the rule action to the request.
    # - `NO_MATCH` - Treat the web request as not matching the rule
    #   statement.
    member fallback_behavior : (AWS::WAFV2::FallbackBehavior | ::String), "FallbackBehavior", converter: AWS::WAFV2::Converters::FallbackBehavior, required: true

    # **Required.**
    # The position in the header to search for the IP address. The header
    # can contain IP addresses of the original client and also of proxies.
    # For example, the header value could be `10.1.1.1, 127.0.0.0,
    # 10.10.10.10` where the first IP address identifies the original client
    # and the rest identify proxies that the request went through.
    #
    # The options for this setting are the following:
    #
    # - FIRST - Inspect the first IP address in the list of IP addresses in
    #   the header. This is usually the client's original IP.
    # - LAST - Inspect the last IP address in the list of IP addresses in
    #   the header.
    # - ANY - Inspect all IP addresses in the header for a match. If the
    #   header contains more than 10 IP addresses, WAF inspects the last 10.
    member position : (AWS::WAFV2::ForwardedIPPosition | ::String), "Position", converter: AWS::WAFV2::Converters::ForwardedIPPosition, required: true

    define_shape_methods
  end

  # A rule statement used to detect web requests coming from particular IP
  # addresses or address ranges. To use this, create an IPSet that specifies
  # the addresses you want to detect, then use the ARN of that set in this
  # statement. To create an IP set, see CreateIPSet.
  #
  # Each IP set rule statement references an IP set. You create and maintain
  # the set independent of your rules. This allows you to use the single set
  # in multiple rules. When you update the referenced set, WAF automatically
  # updates all rules that reference it.
  class IPSetReferenceStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the IPSet that this statement
    # references.
    member arn : ::String, "ARN", required: true

    # The configuration for inspecting IP addresses in an HTTP header that
    # you specify, instead of using the IP address that's reported by the
    # web request origin. Commonly, this is the X-Forwarded-For (XFF)
    # header, but you can specify any header name.
    #
    # **Note:**
    #
    # If the specified header isn't present in the request, WAF doesn't
    # apply the rule to the web request at all.
    member ip_set_forwarded_ip_config : AWS::WAFV2::IPSetForwardedIPConfig, "IPSetForwardedIPConfig"

    define_shape_methods
  end

  # High-level information about an IPSet, returned by operations like
  # create and list. This provides information like the ID, that you can use
  # to retrieve and manage an `IPSet`, and the ARN, that you provide to the
  # IPSetReferenceStatement to use the address set in a Rule.
  class IPSetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the IP set. You cannot change the name of an `IPSet` after
    # you create it.
    member name : ::String, "Name"

    # A unique identifier for the set. This ID is returned in the responses
    # to create and list commands. You provide it to operations like update
    # and delete.
    member id : ::String, "Id"

    # A description of the IP set that helps with identification.
    member description : ::String, "Description"

    # A token used for optimistic locking. WAF returns a token to your `get`
    # and `list` requests, to mark the state of the entity at the time of
    # the request. To make changes to the entity associated with the token,
    # you provide the token to operations like `update` and `delete`. WAF
    # uses the token to ensure that no changes have been made to the entity
    # since you last retrieved it. If a change has been made, the update
    # fails with a `WAFOptimisticLockException`. If this happens, perform
    # another `get`, and use the new token returned by that operation.
    member lock_token : ::String, "LockToken"

    # The Amazon Resource Name (ARN) of the entity.
    member arn : ::String, "ARN"

    define_shape_methods
  end

  # Used for CAPTCHA and challenge token settings. Determines how long a
  # `CAPTCHA` or challenge timestamp remains valid after WAF updates it for
  # a successful `CAPTCHA` or challenge response.
  class ImmunityTimeProperty
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The amount of time, in seconds, that a `CAPTCHA` or challenge
    # timestamp is considered valid by WAF. The default setting is 300.
    #
    # For the Challenge action, the minimum setting is 300.
    member immunity_time : ::Int64, "ImmunityTime", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::InspectionLevel, InspectionLevel,
    {Common, "COMMON", ""},
    {Targeted, "TARGETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::IntervalType, IntervalType,
    {Minutely, "MINUTELY", ""},
    {FiveMinutely, "FIVE_MINUTELY", ""},
    {Hourly, "HOURLY", ""},
    {Daily, "DAILY", ""},
  )

  # Available for use with Amazon CloudFront distributions, Application Load
  # Balancers, and Elastic Load Balancing for Envoy proxies. Match against
  # the request's JA3 fingerprint. The JA3 fingerprint is a 32-character
  # hash derived from the TLS Client Hello of an incoming request. This
  # fingerprint serves as a unique identifier for the client's TLS
  # configuration. WAF calculates and logs this fingerprint for each
  # 						request that has enough TLS Client Hello information for the
  # calculation. Almost all web requests include this information.
  #
  # **Note:**
  #
  # You can use this choice with a `ByteMatchStatement`,
  # `RegexMatchStatement`, `RegexPatternSetReferenceStatement`, or
  # `SizeConstraintStatement`. You can't use it with `SqliMatchStatement` or
  # `XssMatchStatement`.
  #
  # You can obtain the JA3 fingerprint for client requests from the web ACL
  # logs. 						If WAF is able to calculate the fingerprint, it includes it
  # in the logs. 						For information about the logging fields, see [Log
  # fields](https://docs.aws.amazon.com/waf/latest/developerguide/logging-fields.html)
  # in the *WAF Developer Guide*.
  #
  # Provide the JA3 fingerprint string from the logs in your string match
  # statement 							specification, to match with any future requests that
  # have the same TLS configuration. To match a group of TLS configurations
  # with a single pattern, use a regex statement.
  class JA3Fingerprint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The match status to assign to the web request if the request doesn't
    # have a JA3 fingerprint.
    #
    # You can specify the following fallback behaviors:
    #
    # - `MATCH` - Treat the web request as matching the rule statement. WAF
    #   applies the rule action to the request.
    # - `NO_MATCH` - Treat the web request as not matching the rule
    #   statement.
    member fallback_behavior : (AWS::WAFV2::FallbackBehavior | ::String), "FallbackBehavior", converter: AWS::WAFV2::Converters::FallbackBehavior, required: true

    define_shape_methods
  end

  # Available for use with Amazon CloudFront distributions, Application Load
  # Balancers, and Elastic Load Balancing for Envoy proxies. Match against
  # the request's JA4 fingerprint. The JA4 fingerprint is a 36-character
  # hash derived from the TLS Client Hello of an incoming request. This
  # fingerprint serves as a unique identifier for the client's TLS
  # configuration. WAF calculates and logs this fingerprint for each
  # 						request that has enough TLS Client Hello information for the
  # calculation. Almost all web requests include this information.
  #
  # **Note:**
  #
  # You can use this choice with a `ByteMatchStatement`,
  # `RegexMatchStatement`, `RegexPatternSetReferenceStatement`, or
  # `SizeConstraintStatement`. You can't use it with `SqliMatchStatement` or
  # `XssMatchStatement`.
  #
  # You can obtain the JA4 fingerprint for client requests from the web ACL
  # logs. 						If WAF is able to calculate the fingerprint, it includes it
  # in the logs. 						For information about the logging fields, see [Log
  # fields](https://docs.aws.amazon.com/waf/latest/developerguide/logging-fields.html)
  # in the *WAF Developer Guide*.
  #
  # Provide the JA4 fingerprint string from the logs in your string match
  # statement 							specification, to match with any future requests that
  # have the same TLS configuration. To match a group of TLS configurations
  # with a single pattern, use a regex statement.
  class JA4Fingerprint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The match status to assign to the web request if the request doesn't
    # have a JA4 fingerprint.
    #
    # You can specify the following fallback behaviors:
    #
    # - `MATCH` - Treat the web request as matching the rule statement. WAF
    #   applies the rule action to the request.
    # - `NO_MATCH` - Treat the web request as not matching the rule
    #   statement.
    member fallback_behavior : (AWS::WAFV2::FallbackBehavior | ::String), "FallbackBehavior", converter: AWS::WAFV2::Converters::FallbackBehavior, required: true

    define_shape_methods
  end

  # Inspect the body of the web request as JSON. The body immediately
  # follows the request headers.
  #
  # This is used to indicate the web request component to inspect, in the
  # FieldToMatch specification.
  #
  # Use the specifications in this object to indicate which parts of the
  # JSON body to inspect using the rule's inspection criteria. WAF inspects
  # only the parts of the JSON that result from the matches that you
  # indicate.
  #
  # Example JSON: `"JsonBody": { "MatchPattern": { "All": {} },
  # "MatchScope": "ALL" }`
  #
  # For additional information about this request component option, see
  # [JSON
  # body](https://docs.aws.amazon.com/waf/latest/developerguide/waf-rule-statement-fields-list.html#waf-rule-statement-request-component-json-body)
  # in the *WAF Developer Guide*.
  class JsonBody
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The patterns to look for in the JSON body. WAF inspects the results of
    # these pattern matches against the rule inspection criteria.
    member match_pattern : AWS::WAFV2::JsonMatchPattern, "MatchPattern", required: true

    # **Required.**
    # The parts of the JSON to match against using the `MatchPattern`. If
    # you specify `ALL`, WAF matches against keys and values.
    #
    # `All` does not require a match to be found in the keys and a match to
    # be found in the values. It requires a match to be found in the keys or
    # the values or both. To require a match in the keys and in the values,
    # use a logical `AND` statement to combine two match rules, one that
    # inspects the keys and another that inspects the values.
    member match_scope : (AWS::WAFV2::JsonMatchScope | ::String), "MatchScope", converter: AWS::WAFV2::Converters::JsonMatchScope, required: true

    # What WAF should do if it fails to completely parse the JSON body. The
    # options are the following:
    #
    # - `EVALUATE_AS_STRING` - Inspect the body as plain text. WAF applies
    #   the text transformations and inspection criteria that you defined
    #   for the JSON inspection to the body text string.
    # - `MATCH` - Treat the web request as matching the rule statement. WAF
    #   applies the rule action to the request.
    # - `NO_MATCH` - Treat the web request as not matching the rule
    #   statement.
    #
    # If you don't provide this setting, WAF parses and evaluates the
    # content only up to the first parsing failure that it encounters.
    #
    # **Note:**
    #
    # WAF parsing doesn't fully validate the input JSON string, so parsing
    # can succeed even for invalid JSON. When parsing succeeds, WAF doesn't
    # apply the fallback behavior. For more information, see [JSON
    # body](https://docs.aws.amazon.com/waf/latest/developerguide/waf-rule-statement-fields-list.html#waf-rule-statement-request-component-json-body)
    # in the *WAF Developer Guide*.
    member invalid_fallback_behavior : (AWS::WAFV2::BodyParsingFallbackBehavior | ::String), "InvalidFallbackBehavior", converter: AWS::WAFV2::Converters::BodyParsingFallbackBehavior

    # What WAF should do if the body is larger than WAF can inspect.
    #
    # WAF does not support inspecting the entire contents of the web request
    # body if the body exceeds the limit for the resource type. When a web
    # request body is larger than the limit, the underlying host service
    # only forwards the contents that are within the limit to WAF for
    # inspection.
    #
    # - For AppSync, the limit is fixed at 8 KB (8,192 bytes).
    # - For Application Load Balancer, the default limit is 8 KB (8,192
    #   bytes), and you can change the limit in the web ACL
    #   `AssociationConfig`.
    # - For CloudFront, API Gateway, Amazon Cognito, App Runner, Verified
    #   Access, and Elastic Load Balancing for Envoy, the default limit is
    #   16 KB (16,384 bytes), and you can increase the limit for each
    #   resource type in the web ACL `AssociationConfig`, for additional
    #   processing fees.
    # - For Amplify, use the CloudFront limit.
    #
    # The options for oversize handling are the following:
    #
    # - `CONTINUE` - Inspect the available body contents normally, according
    #   to the rule inspection criteria.
    # - `MATCH` - Treat the web request as matching the rule statement. WAF
    #   applies the rule action to the request.
    # - `NO_MATCH` - Treat the web request as not matching the rule
    #   statement.
    #
    # You can combine the `MATCH` or `NO_MATCH` settings for oversize
    # handling with your rule and web ACL action settings, so that you block
    # any request whose body is over the limit.
    #
    # Default: `CONTINUE`
    member oversize_handling : (AWS::WAFV2::OversizeHandling | ::String), "OversizeHandling", converter: AWS::WAFV2::Converters::OversizeHandling

    define_shape_methods
  end

  # The patterns to look for in the JSON body. WAF inspects the results of
  # these pattern matches against the rule inspection criteria. This is used
  # with the FieldToMatch option `JsonBody`.
  class JsonMatchPattern
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Match all of the elements. See also `MatchScope` in JsonBody.
    #
    # You must specify either this setting or the `IncludedPaths` setting,
    # but not both.
    member all : AWS::WAFV2::All, "All"

    # Match only the specified include paths. See also `MatchScope` in
    # JsonBody.
    #
    # Provide the include paths using JSON Pointer syntax. For example,
    # `"IncludedPaths": ["/dogs/0/name", "/dogs/1/name"]`. For information
    # about this syntax, see the Internet Engineering Task Force (IETF)
    # documentation [JavaScript Object Notation (JSON)
    # Pointer](https://tools.ietf.org/html/rfc6901).
    #
    # You must specify either this setting or the `All` setting, but not
    # both.
    #
    # **Note:**
    #
    # Don't use this option to include all paths. Instead, use the `All`
    # setting.
    member included_paths : ::Array(::String), "IncludedPaths"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::JsonMatchScope, JsonMatchScope,
    {All, "ALL", ""},
    {Key, "KEY", ""},
    {Value, "VALUE", ""},
  )

  # A single label container. This is used as an element of a label array in
  # multiple contexts, for example, in `RuleLabels` inside a Rule and in
  # `Labels` inside a SampledHTTPRequest.
  class Label
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The label string.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::LabelMatchScope, LabelMatchScope,
    {Label, "LABEL", ""},
    {Namespace, "NAMESPACE", ""},
  )

  # A rule statement to match against labels that have been added to the web
  # request by rules that have already run in the web ACL.
  #
  # The label match statement provides the label or namespace string to
  # search for. The label string can represent a part or all of the fully
  # qualified label name that had been added to the web request. Fully
  # qualified labels have a prefix, optional namespaces, and label name. The
  # prefix identifies the rule group or web ACL context of the rule that
  # added the label. If you do not provide the fully qualified name in your
  # label match string, WAF performs the search for labels that were added
  # in the same context as the label match statement.
  class LabelMatchStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specify whether you want to match using the label name or just the
    # namespace.
    member scope : (AWS::WAFV2::LabelMatchScope | ::String), "Scope", converter: AWS::WAFV2::Converters::LabelMatchScope, required: true

    # **Required.**
    # The string to match against. The setting you provide for this depends
    # on the match statement's `Scope` setting:
    #
    # - If the `Scope` indicates `LABEL`, then this specification must
    #   include the name and can include any number of preceding namespace
    #   specifications and prefix up to providing the fully qualified label
    #   name.
    # - If the `Scope` indicates `NAMESPACE`, then this specification can
    #   include any number of contiguous namespace strings, and can include
    #   the entire label namespace prefix from the rule group or web ACL
    #   where the label originates.
    #
    # Labels are case sensitive and components of a label must be separated
    # by colon, for example `NS1:NS2:name`.
    member key : ::String, "Key", required: true

    define_shape_methods
  end

  # A single label name condition for a Condition in a logging filter.
  class LabelNameCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The label name that a log record must contain in order to meet the
    # condition. This must be a fully qualified label name. Fully qualified
    # labels have a prefix, optional namespaces, and label name. The prefix
    # identifies the rule group or web ACL context of the rule that added
    # the label.
    member label_name : ::String, "LabelName", required: true

    define_shape_methods
  end

  # List of labels used by one or more of the rules of a RuleGroup. This
  # summary object is used for the following rule group lists:
  #
  # - `AvailableLabels` - Labels that rules add to matching requests. These
  #   labels are defined in the `RuleLabels` for a Rule.
  # - `ConsumedLabels` - Labels that rules match against. These labels are
  #   defined in a `LabelMatchStatement` specification, in the Statement
  #   definition of a rule.
  class LabelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An individual label specification.
    member name : ::String, "Name"

    define_shape_methods
  end

  class ListAPIKeysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    # The maximum number of objects that you want WAF to return for this
    # request. If more objects are available, in the response, WAF provides
    # a `NextMarker` value that you can use in a subsequent call to get the
    # next batch of objects.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListAPIKeysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    # The array of key summaries. If you specified a `Limit` in your
    # request, this might not be the full list.
    member api_key_summaries : ::Array(AWS::WAFV2::APIKeySummary), "APIKeySummaries"

    # The CAPTCHA application integration URL, for use in your JavaScript
    # implementation.
    member application_integration_url : ::String, "ApplicationIntegrationURL"

    define_shape_methods
  end

  class ListAvailableManagedRuleGroupVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the managed rule group vendor. You use this, along with
    # the rule group name, to identify a rule group.
    member vendor_name : ::String, "VendorName", required: true

    # **Required.**
    # The name of the managed rule group. You use this, along with the
    # vendor name, to identify the rule group.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    # The maximum number of objects that you want WAF to return for this
    # request. If more objects are available, in the response, WAF provides
    # a `NextMarker` value that you can use in a subsequent call to get the
    # next batch of objects.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListAvailableManagedRuleGroupVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    # The versions that are currently available for the specified managed
    # rule group. If you specified a `Limit` in your request, this might not
    # be the full list.
    member versions : ::Array(AWS::WAFV2::ManagedRuleGroupVersion), "Versions"

    # The name of the version that's currently set as the default.
    member current_default_version : ::String, "CurrentDefaultVersion"

    define_shape_methods
  end

  class ListAvailableManagedRuleGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    # The maximum number of objects that you want WAF to return for this
    # request. If more objects are available, in the response, WAF provides
    # a `NextMarker` value that you can use in a subsequent call to get the
    # next batch of objects.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListAvailableManagedRuleGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    # Array of managed rule groups that you can use. If you specified a
    # `Limit` in your request, this might not be the full list.
    member managed_rule_groups : ::Array(AWS::WAFV2::ManagedRuleGroupSummary), "ManagedRuleGroups"

    define_shape_methods
  end

  class ListEventActorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # The time range for the event actors to return. The time window can't
    # be longer than one year.
    member time_window : AWS::WAFV2::TimeWindow, "TimeWindow", required: true

    # The field to sort event actors by. The only supported value is
    # `EVENT_COUNT`.
    member sort_by : (AWS::WAFV2::EventActorSortBy | ::String), "SortBy", converter: AWS::WAFV2::Converters::EventActorSortBy

    # The maximum number of event actors that you want WAF to return for
    # this request. Valid values are 1 to 100. If more event actors are
    # available, WAF returns a `NextMarker` value in the response that you
    # can use in a subsequent call to get the next batch of event actors.
    member limit : ::Int32, "Limit"

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class ListEventActorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of event actor summaries.
    member event_actors : ::Array(AWS::WAFV2::EventActorSummary), "EventActors", required: true

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class ListEventsByWebACLRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the web ACL whose events you want to
    # retrieve.
    member web_acl_arn : ::String, "WebAclArn", required: true

    # The time range for the events to return. If you don't specify a time
    # window, WAF returns events from the past year. The time window can't
    # be longer than one year.
    member time_window : AWS::WAFV2::TimeWindow, "TimeWindow"

    # Filters that narrow the results by event category or by the Amazon
    # Resource Name (ARN) of the protected resource. You can specify up to 8
    # filters.
    member filters : ::Array(AWS::WAFV2::EventFilter), "Filters"

    # Filters that narrow the results to events that involve the specified
    # API patterns. If you specify more than one API pattern filter, WAF
    # returns the events that match any of the filters. You can specify up
    # to 20 API pattern filters.
    member api_pattern_filters : ::Array(AWS::WAFV2::ApiPatternFilter), "ApiPatternFilters"

    # The maximum number of events that you want WAF to return for this
    # request. Valid values are 1 to 20. If more events are available, WAF
    # returns a `NextMarker` value in the response that you can use in a
    # subsequent call to get the next batch of events.
    member limit : ::Int32, "Limit"

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    #
    # The marker is valid only for a request with the same `WebAclArn`,
    # `TimeWindow`, `Filters`, `SortBy`, and `SortOrder` settings as the
    # request that returned it.
    member next_marker : ::String, "NextMarker"

    # The order in which WAF sorts the events. Valid values:
    #
    # - `ASC` - Sort in ascending order.
    # - `DESC` - Sort in descending order. This is the default.
    member sort_order : (AWS::WAFV2::SortOrder | ::String), "SortOrder", converter: AWS::WAFV2::Converters::SortOrder

    # The field that WAF sorts the events by. Valid values:
    #
    # - `CONFIDENCE` - Sort by the confidence level of the event detection.
    # - `END_TIME` - Sort by the time that the event ended.
    # - `START_TIME` - Sort by the time that the event started.
    member sort_by : (AWS::WAFV2::EventSortBy | ::String), "SortBy", converter: AWS::WAFV2::Converters::EventSortBy

    # Additional fields to return with each event summary. By default, the
    # response includes only the default summary fields.
    #
    # Specify `TIMELINE` to return the timeline of each event in
    # `ApiSecurityEventDetail$Timeline`.
    member include_ : ::Array((AWS::WAFV2::EventIncludeField | ::String)), "Include", converter: ::JSON::ArrayConverter(AWS::WAFV2::Converters::EventIncludeField)

    define_shape_methods
  end

  class ListEventsByWebACLResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of event summaries.
    member events : ::Array(AWS::WAFV2::EventDetailSummary), "Events", required: true

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class ListEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # The time range for the events to return. If you don't specify a time
    # window, WAF returns events from the past year. The time window can't
    # be longer than one year.
    member time_window : AWS::WAFV2::TimeWindow, "TimeWindow"

    # Filters that narrow the results by event category or by the Amazon
    # Resource Name (ARN) of the protected resource. You can specify up to 8
    # filters.
    member filters : ::Array(AWS::WAFV2::EventFilter), "Filters"

    # Filters that narrow the results to events that involve the specified
    # API patterns. If you specify more than one API pattern filter, WAF
    # returns the events that match any of the filters. You can specify up
    # to 20 API pattern filters.
    member api_pattern_filters : ::Array(AWS::WAFV2::ApiPatternFilter), "ApiPatternFilters"

    # The maximum number of events that you want WAF to return for this
    # request. Valid values are 1 to 20. If more events are available, WAF
    # returns a `NextMarker` value in the response that you can use in a
    # subsequent call to get the next batch of events.
    member limit : ::Int32, "Limit"

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    #
    # The marker is valid only for a request with the same `TimeWindow`,
    # `Filters`, `SortBy`, and `SortOrder` settings as the request that
    # returned it.
    member next_marker : ::String, "NextMarker"

    # The order in which WAF sorts the events. Valid values:
    #
    # - `ASC` - Sort in ascending order.
    # - `DESC` - Sort in descending order. This is the default.
    member sort_order : (AWS::WAFV2::SortOrder | ::String), "SortOrder", converter: AWS::WAFV2::Converters::SortOrder

    # The field that WAF sorts the events by. Valid values:
    #
    # - `CONFIDENCE` - Sort by the confidence level of the event detection.
    # - `END_TIME` - Sort by the time that the event ended.
    # - `START_TIME` - Sort by the time that the event started.
    member sort_by : (AWS::WAFV2::EventSortBy | ::String), "SortBy", converter: AWS::WAFV2::Converters::EventSortBy

    # Additional fields to return with each event summary. By default, the
    # response includes only the default summary fields.
    #
    # Specify `TIMELINE` to return the timeline of each event in
    # `ApiSecurityEventDetail$Timeline`.
    member include_ : ::Array((AWS::WAFV2::EventIncludeField | ::String)), "Include", converter: ::JSON::ArrayConverter(AWS::WAFV2::Converters::EventIncludeField)

    define_shape_methods
  end

  class ListEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of event summaries.
    member events : ::Array(AWS::WAFV2::EventDetailSummary), "Events", required: true

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class ListIPSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    # The maximum number of objects that you want WAF to return for this
    # request. If more objects are available, in the response, WAF provides
    # a `NextMarker` value that you can use in a subsequent call to get the
    # next batch of objects.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListIPSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    # Array of IPSets. If you specified a `Limit` in your request, this
    # might not be the full list.
    member ip_sets : ::Array(AWS::WAFV2::IPSetSummary), "IPSets"

    define_shape_methods
  end

  class ListLoggingConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    # The maximum number of objects that you want WAF to return for this
    # request. If more objects are available, in the response, WAF provides
    # a `NextMarker` value that you can use in a subsequent call to get the
    # next batch of objects.
    member limit : ::Int32, "Limit"

    # The owner of the logging configuration, which must be set to
    # `CUSTOMER` for the configurations that you manage.
    #
    # The log scope `SECURITY_LAKE` indicates a configuration that is
    # managed through Amazon Security Lake. You can use Security Lake to
    # collect log and event data from various sources for normalization,
    # analysis, and management. For information, see [Collecting data from
    # Amazon Web Services
    # services](https://docs.aws.amazon.com/security-lake/latest/userguide/internal-sources.html)
    # in the *Amazon Security Lake user guide*.
    #
    # The log scope `CLOUDWATCH_TELEMETRY_RULE_MANAGED` indicates a
    # configuration that is managed through Amazon CloudWatch Logs for
    # telemetry data collection and analysis. For information, see [What is
    # Amazon CloudWatch Logs
    # ?](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/WhatIsCloudWatchLogs.html)
    # in the *Amazon CloudWatch Logs user guide*.
    #
    # Default: `CUSTOMER`
    member log_scope : (AWS::WAFV2::LogScope | ::String), "LogScope", converter: AWS::WAFV2::Converters::LogScope

    define_shape_methods
  end

  class ListLoggingConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Array of logging configurations. If you specified a `Limit` in your
    # request, this might not be the full list.
    member logging_configurations : ::Array(AWS::WAFV2::LoggingConfiguration), "LoggingConfigurations"

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class ListManagedRuleSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    # The maximum number of objects that you want WAF to return for this
    # request. If more objects are available, in the response, WAF provides
    # a `NextMarker` value that you can use in a subsequent call to get the
    # next batch of objects.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListManagedRuleSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    # Your managed rule sets. If you specified a `Limit` in your request,
    # this might not be the full list.
    member managed_rule_sets : ::Array(AWS::WAFV2::ManagedRuleSetSummary), "ManagedRuleSets"

    define_shape_methods
  end

  class ListMobileSdkReleasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The device platform to retrieve the list for.
    member platform : (AWS::WAFV2::Platform | ::String), "Platform", converter: AWS::WAFV2::Converters::Platform, required: true

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    # The maximum number of objects that you want WAF to return for this
    # request. If more objects are available, in the response, WAF provides
    # a `NextMarker` value that you can use in a subsequent call to get the
    # next batch of objects.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListMobileSdkReleasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The high level information for the available SDK releases. If you
    # specified a `Limit` in your request, this might not be the full list.
    member release_summaries : ::Array(AWS::WAFV2::ReleaseSummary), "ReleaseSummaries"

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class ListRegexPatternSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    # The maximum number of objects that you want WAF to return for this
    # request. If more objects are available, in the response, WAF provides
    # a `NextMarker` value that you can use in a subsequent call to get the
    # next batch of objects.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListRegexPatternSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    # Array of regex pattern sets. If you specified a `Limit` in your
    # request, this might not be the full list.
    member regex_pattern_sets : ::Array(AWS::WAFV2::RegexPatternSetSummary), "RegexPatternSets"

    define_shape_methods
  end

  class ListResourcesForWebACLRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the web ACL.
    member web_acl_arn : ::String, "WebACLArn", required: true

    # Retrieves the web ACLs that are used by the specified resource type.
    #
    # For Amazon CloudFront, don't use this call. Instead, use the
    # CloudFront call `ListDistributionsByWebACLId`. For information, see
    # [ListDistributionsByWebACLId](https://docs.aws.amazon.com/cloudfront/latest/APIReference/API_ListDistributionsByWebACLId.html)
    # in the *Amazon CloudFront API Reference*.
    #
    # **Note:**
    #
    # If you don't provide a resource type, the call uses the resource type
    # `APPLICATION_LOAD_BALANCER`.
    #
    # Default: `APPLICATION_LOAD_BALANCER`
    member resource_type : (AWS::WAFV2::ResourceType | ::String), "ResourceType", converter: AWS::WAFV2::Converters::ResourceType

    define_shape_methods
  end

  class ListResourcesForWebACLResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The array of Amazon Resource Names (ARNs) of the associated resources.
    member resource_arns : ::Array(::String), "ResourceArns"

    define_shape_methods
  end

  class ListRuleGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    # The maximum number of objects that you want WAF to return for this
    # request. If more objects are available, in the response, WAF provides
    # a `NextMarker` value that you can use in a subsequent call to get the
    # next batch of objects.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListRuleGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    # Array of rule groups. If you specified a `Limit` in your request, this
    # might not be the full list.
    member rule_groups : ::Array(AWS::WAFV2::RuleGroupSummary), "RuleGroups"

    define_shape_methods
  end

  class ListSettlementRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time range for the query. Specify start and end timestamps.
    member time_window : AWS::WAFV2::TimeWindow, "TimeWindow", required: true

    # **Required.**
    # Specifies whether this is for a Amazon CloudFront distribution
    # (`CLOUDFRONT`) or for a regional application (`REGIONAL`).
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # The currency for the amounts in the response.
    member currency : (AWS::WAFV2::Currency | ::String), "Currency", converter: AWS::WAFV2::Converters::Currency, required: true

    # Optional filters to narrow the results. You can filter by payer
    # address, status, source name, network, or other settlement fields.
    member filters : ::Array(AWS::WAFV2::MonetizationFilter), "Filters"

    # The field to sort settlement records by: `TIMESTAMP`, `AMOUNT`,
    # `NAME`, or `STATUS`.
    member sort_by : (AWS::WAFV2::SettlementSortBy | ::String), "SortBy", converter: AWS::WAFV2::Converters::SettlementSortBy

    # The sort order: `ASC` for ascending or `DESC` for descending.
    member sort_order : (AWS::WAFV2::SortOrder | ::String), "SortOrder", converter: AWS::WAFV2::Converters::SortOrder

    # The maximum number of settlement records to return. Minimum: 1.
    # Maximum: 100.
    member limit : ::Int32, "Limit"

    # When you get a paginated response, this marker indicates that
    # additional results are available.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class ListSettlementRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of settlement records.
    member settlements : ::Array(AWS::WAFV2::SettlementRecord), "Settlements"

    # When you get a paginated response, this marker indicates that
    # additional results are available.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    # The maximum number of objects that you want WAF to return for this
    # request. If more objects are available, in the response, WAF provides
    # a `NextMarker` value that you can use in a subsequent call to get the
    # next batch of objects.
    member limit : ::Int32, "Limit"

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    # The collection of tagging definitions for the resource. If you
    # specified a `Limit` in your request, this might not be the full list.
    member tag_info_for_resource : AWS::WAFV2::TagInfoForResource, "TagInfoForResource"

    define_shape_methods
  end

  class ListWebACLsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    # The maximum number of objects that you want WAF to return for this
    # request. If more objects are available, in the response, WAF provides
    # a `NextMarker` value that you can use in a subsequent call to get the
    # next batch of objects.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListWebACLsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When you request a list of objects with a `Limit` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # limit, WAF returns a `NextMarker` value in the response. To retrieve
    # the next batch of objects, provide the marker from the prior call in
    # your next request.
    member next_marker : ::String, "NextMarker"

    # Array of web ACLs. If you specified a `Limit` in your request, this
    # might not be the full list.
    member web_ac_ls : ::Array(AWS::WAFV2::WebACLSummary), "WebACLs"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::LogScope, LogScope,
    {Customer, "CUSTOMER", ""},
    {SecurityLake, "SECURITY_LAKE", ""},
    {CloudwatchTelemetryRuleManaged, "CLOUDWATCH_TELEMETRY_RULE_MANAGED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::LogType, LogType,
    {WafLogs, "WAF_LOGS", ""},
  )

  # Defines an association between logging destinations and a web ACL
  # resource, for logging from WAF. As part of the association, you can
  # specify parts of the standard logging fields to keep out of the logs and
  # you can specify filters so that you log only a subset of the logging
  # records.
  #
  # If you configure data protection for the web ACL, the protection applies
  # to the data that WAF sends to the logs.
  #
  # **Note:**
  #
  # You can define one logging destination per web ACL.
  #
  # You can access information about the traffic that WAF inspects using the
  # following steps:
  #
  # - Create your logging destination. You can use an Amazon CloudWatch Logs
  #   log group, an Amazon Simple Storage Service (Amazon S3) bucket, or an
  #   Amazon Kinesis Data Firehose. The name that you give the destination
  #   must start with `aws-waf-logs-`. Depending on the type of destination,
  #   you might need to configure additional settings or permissions. For
  #   configuration requirements and pricing information for each
  #   destination type, see [Logging web ACL
  #   traffic](https://docs.aws.amazon.com/waf/latest/developerguide/logging.html)
  #   in the *WAF Developer Guide*.
  # - Associate your logging destination to your web ACL using a
  #   `PutLoggingConfiguration` request.
  #
  # When you successfully enable logging using a `PutLoggingConfiguration`
  # request, WAF creates an additional role or policy that is required to
  # write logs to the logging destination. For an Amazon CloudWatch Logs log
  # group, WAF creates a resource policy on the log group. For an Amazon S3
  # bucket, WAF creates a bucket policy. For an Amazon Kinesis Data
  # Firehose, WAF creates a service-linked role.
  #
  # For additional information about web ACL logging, see [Logging web ACL
  # traffic
  # information](https://docs.aws.amazon.com/waf/latest/developerguide/logging.html)
  # in the *WAF Developer Guide*.
  class LoggingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the web ACL that you want to
    # associate with `LogDestinationConfigs`.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The logging destination configuration that you want to associate with
    # the web ACL.
    #
    # **Note:**
    #
    # You can associate one logging destination to a web ACL.
    member log_destination_configs : ::Array(::String), "LogDestinationConfigs", required: true

    # The parts of the request that you want to keep out of the logs.
    #
    # For example, if you redact the `SingleHeader` field, the `HEADER`
    # field in the logs will be `REDACTED` for all rules that use the
    # `SingleHeader` `FieldToMatch` setting.
    #
    # If you configure data protection for the web ACL, the protection
    # applies to the data that WAF sends to the logs.
    #
    # Redaction applies only to the component that's specified in the rule's
    # `FieldToMatch` setting, so the `SingleHeader` redaction doesn't apply
    # to rules that use the `Headers` `FieldToMatch`.
    #
    # **Note:**
    #
    # You can specify only the following fields for redaction: `UriPath`,
    # `QueryString`, `SingleHeader`, and `Method`.
    #
    # **Note:**
    #
    # This setting has no impact on request sampling. You can only exclude
    # fields from request sampling by disabling sampling in the web ACL
    # visibility configuration or by configuring data protection for the web
    # ACL.
    member redacted_fields : ::Array(AWS::WAFV2::FieldToMatch), "RedactedFields"

    # Indicates whether the logging configuration was created by Firewall
    # Manager, as part of an WAF policy configuration. If true, only
    # Firewall Manager can modify or delete the configuration.
    #
    # The logging configuration can be created by Firewall Manager for use
    # with any web ACL that Firewall Manager is using for an WAF policy. Web
    # ACLs that Firewall Manager creates and uses have their
    # `ManagedByFirewallManager` property set to true. Web ACLs that were
    # created by a customer account and then retrofitted by Firewall Manager
    # for use by a policy have their `RetrofittedByFirewallManager` property
    # set to true. For either case, any corresponding logging configuration
    # will indicate `ManagedByFirewallManager`.
    member managed_by_firewall_manager : ::Bool, "ManagedByFirewallManager", default: false

    # Filtering that specifies which web requests are kept in the logs and
    # which are dropped. You can filter on the rule action and on the web
    # request labels that were applied by matching rules during web ACL
    # evaluation.
    member logging_filter : AWS::WAFV2::LoggingFilter, "LoggingFilter"

    # Used to distinguish between various logging options. Currently, there
    # is one option.
    #
    # Default: `WAF_LOGS`
    member log_type : (AWS::WAFV2::LogType | ::String), "LogType", converter: AWS::WAFV2::Converters::LogType

    # The owner of the logging configuration, which must be set to
    # `CUSTOMER` for the configurations that you manage.
    #
    # The log scope `SECURITY_LAKE` indicates a configuration that is
    # managed through Amazon Security Lake. You can use Security Lake to
    # collect log and event data from various sources for normalization,
    # analysis, and management. For information, see [Collecting data from
    # Amazon Web Services
    # services](https://docs.aws.amazon.com/security-lake/latest/userguide/internal-sources.html)
    # in the *Amazon Security Lake user guide*.
    #
    # The log scope `CLOUDWATCH_TELEMETRY_RULE_MANAGED` indicates a
    # configuration that is managed through Amazon CloudWatch Logs for
    # telemetry data collection and analysis. For information, see [What is
    # Amazon CloudWatch Logs
    # ?](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/WhatIsCloudWatchLogs.html)
    # in the *Amazon CloudWatch Logs user guide*.
    #
    # Default: `CUSTOMER`
    member log_scope : (AWS::WAFV2::LogScope | ::String), "LogScope", converter: AWS::WAFV2::Converters::LogScope

    define_shape_methods
  end

  # Filtering that specifies which web requests are kept in the logs and
  # which are dropped, defined for a web ACL's LoggingConfiguration.
  #
  # You can filter on the rule action and on the web request labels that
  # were applied by matching rules during web ACL evaluation.
  class LoggingFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The filters that you want to apply to the logs.
    member filters : ::Array(AWS::WAFV2::Filter), "Filters", required: true

    # **Required.**
    # Default handling for logs that don't match any of the specified
    # filtering conditions.
    member default_behavior : (AWS::WAFV2::FilterBehavior | ::String), "DefaultBehavior", converter: AWS::WAFV2::Converters::FilterBehavior, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::LowReputationMode, LowReputationMode,
    {ActiveUnderDdos, "ACTIVE_UNDER_DDOS", ""},
    {AlwaysOn, "ALWAYS_ON", ""},
  )

  # The properties of a managed product, such as an Amazon Web Services
  # Managed Rules rule group or an Amazon Web Services Marketplace managed
  # rule group.
  class ManagedProductDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the managed rule group vendor. You use this, along with
    # the rule group name, to identify a rule group.
    member vendor_name : ::String, "VendorName"

    # The name of the managed rule group. For example,
    # `AWSManagedRulesAnonymousIpList` or `AWSManagedRulesATPRuleSet`.
    member managed_rule_set_name : ::String, "ManagedRuleSetName"

    # A unique identifier for the rule group. This ID is returned in the
    # responses to create and list commands. You provide it to operations
    # like update and delete.
    member product_id : ::String, "ProductId"

    # For Amazon Web Services Marketplace managed rule groups only, the link
    # to the rule group product page.
    member product_link : ::String, "ProductLink"

    # The display name for the managed rule group. For example, `Anonymous
    # IP list` or `Account takeover prevention`.
    member product_title : ::String, "ProductTitle"

    # A short description of the managed rule group.
    member product_description : ::String, "ProductDescription"

    # The Amazon resource name (ARN) of the Amazon Simple Notification
    # Service SNS topic that's used to provide notification of changes to
    # the managed rule group. You can subscribe to the SNS topic to receive
    # notifications when the managed rule group is modified, such as for new
    # versions and for version expiration. For more information, see the
    # [Amazon Simple Notification Service Developer
    # Guide](https://docs.aws.amazon.com/sns/latest/dg/welcome.html).
    member sns_topic_arn : ::String, "SnsTopicArn"

    # Indicates whether the rule group is versioned.
    member is_versioning_supported : ::Bool, "IsVersioningSupported", default: false

    # Indicates whether the rule group provides an advanced set of
    # protections, such as the the Amazon Web Services Managed Rules rule
    # groups that are used for WAF intelligent threat mitigation.
    member is_advanced_managed_rule_set : ::Bool, "IsAdvancedManagedRuleSet", default: false

    define_shape_methods
  end

  # Additional information that's used by a managed rule group. Many managed
  # rule groups don't require this.
  #
  # The rule groups used for intelligent threat mitigation require
  # additional configuration:
  #
  # - Use the `AWSManagedRulesACFPRuleSet` configuration object to configure
  #   the account creation fraud prevention managed rule group. The
  #   configuration includes the registration and sign-up pages of your
  #   application and the locations in the account creation request payload
  #   of data, such as the user email and phone number fields.
  # - Use the `AWSManagedRulesAISecurityRuleSet` configuration object to
  #   configure the AI security managed rule group. The configuration
  #   specifies whether the rule group uses Amazon Bedrock Guardrails to
  #   inspect web requests, or web requests and responses, and the IAM role
  #   that WAF uses to call Amazon Bedrock Guardrails.
  # - Use the `AWSManagedRulesAntiDDoSRuleSet` configuration object to
  #   configure the anti-DDoS managed rule group. The configuration includes
  #   the sensitivity levels to use in the rules that typically block and
  #   challenge requests that might be participating in DDoS attacks and the
  #   specification to use to indicate whether a request can handle a silent
  #   browser challenge.
  # - Use the `AWSManagedRulesATPRuleSet` configuration object to configure
  #   the account takeover prevention managed rule group. The configuration
  #   includes the sign-in page of your application and the locations in the
  #   login request payload of data such as the username and password.
  # - Use the `AWSManagedRulesBotControlRuleSet` configuration object to
  #   configure the protection level that you want the Bot Control rule
  #   group to use.
  #
  # For example specifications, see the examples section of CreateWebACL.
  class ManagedRuleGroupConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Deprecated.** Deprecated. Use AWSManagedRulesATPRuleSet LoginPath
    #
    # **Note:**
    #
    # Instead of this setting, provide your configuration under
    # `AWSManagedRulesATPRuleSet`.
    member login_path : ::String, "LoginPath"

    # **Deprecated.** Deprecated. Use AWSManagedRulesATPRuleSet
    # RequestInspection PayloadType
    #
    # **Note:**
    #
    # Instead of this setting, provide your configuration under the request
    # inspection configuration for `AWSManagedRulesATPRuleSet` or
    # `AWSManagedRulesACFPRuleSet`.
    member payload_type : (AWS::WAFV2::PayloadType | ::String), "PayloadType", converter: AWS::WAFV2::Converters::PayloadType

    # **Deprecated.** Deprecated. Use AWSManagedRulesATPRuleSet
    # RequestInspection UsernameField
    #
    # **Note:**
    #
    # Instead of this setting, provide your configuration under the request
    # inspection configuration for `AWSManagedRulesATPRuleSet` or
    # `AWSManagedRulesACFPRuleSet`.
    member username_field : AWS::WAFV2::UsernameField, "UsernameField"

    # **Deprecated.** Deprecated. Use AWSManagedRulesATPRuleSet
    # RequestInspection PasswordField
    #
    # **Note:**
    #
    # Instead of this setting, provide your configuration under the request
    # inspection configuration for `AWSManagedRulesATPRuleSet` or
    # `AWSManagedRulesACFPRuleSet`.
    member password_field : AWS::WAFV2::PasswordField, "PasswordField"

    # Additional configuration for using the Bot Control managed rule group.
    # Use this to specify the inspection level that you want to use. For
    # information about using the Bot Control managed rule group, see [WAF
    # Bot Control rule
    # group](https://docs.aws.amazon.com/waf/latest/developerguide/aws-managed-rule-groups-bot.html)
    # and [WAF Bot
    # Control](https://docs.aws.amazon.com/waf/latest/developerguide/waf-bot-control.html)
    # in the *WAF Developer Guide*.
    member aws_managed_rules_bot_control_rule_set : AWS::WAFV2::AWSManagedRulesBotControlRuleSet, "AWSManagedRulesBotControlRuleSet"

    # Additional configuration for using the account takeover prevention
    # (ATP) managed rule group, `AWSManagedRulesATPRuleSet`. Use this to
    # provide login request information to the rule group. For web ACLs that
    # protect CloudFront distributions, use this to also provide the
    # information about how your distribution responds to login requests.
    #
    # This configuration replaces the individual configuration fields in
    # `ManagedRuleGroupConfig` and provides additional feature
    # configuration.
    #
    # For information about using the ATP managed rule group, see [WAF Fraud
    # Control account takeover prevention (ATP) rule
    # group](https://docs.aws.amazon.com/waf/latest/developerguide/aws-managed-rule-groups-atp.html)
    # and [WAF Fraud Control account takeover prevention
    # (ATP)](https://docs.aws.amazon.com/waf/latest/developerguide/waf-atp.html)
    # in the *WAF Developer Guide*.
    member aws_managed_rules_atp_rule_set : AWS::WAFV2::AWSManagedRulesATPRuleSet, "AWSManagedRulesATPRuleSet"

    # Additional configuration for using the account creation fraud
    # prevention (ACFP) managed rule group, `AWSManagedRulesACFPRuleSet`.
    # Use this to provide account creation request information to the rule
    # group. For web ACLs that protect CloudFront distributions, use this to
    # also provide the information about how your distribution responds to
    # account creation requests.
    #
    # For information about using the ACFP managed rule group, see [WAF
    # Fraud Control account creation fraud prevention (ACFP) rule
    # group](https://docs.aws.amazon.com/waf/latest/developerguide/aws-managed-rule-groups-acfp.html)
    # and [WAF Fraud Control account creation fraud prevention
    # (ACFP)](https://docs.aws.amazon.com/waf/latest/developerguide/waf-acfp.html)
    # in the *WAF Developer Guide*.
    member aws_managed_rules_acfp_rule_set : AWS::WAFV2::AWSManagedRulesACFPRuleSet, "AWSManagedRulesACFPRuleSet"

    # Additional configuration for using the anti-DDoS managed rule group,
    # `AWSManagedRulesAntiDDoSRuleSet`. Use this to configure anti-DDoS
    # behavior for the rule group.
    #
    # For information about using the anti-DDoS managed rule group, see [WAF
    # Anti-DDoS rule
    # group](https://docs.aws.amazon.com/waf/latest/developerguide/aws-managed-rule-groups-anti-ddos.html)
    # and [Distributed Denial of Service (DDoS)
    # prevention](https://docs.aws.amazon.com/waf/latest/developerguide/waf-anti-ddos.html)
    # in the *WAF Developer Guide*.
    member aws_managed_rules_anti_d_do_s_rule_set : AWS::WAFV2::AWSManagedRulesAntiDDoSRuleSet, "AWSManagedRulesAntiDDoSRuleSet"

    # Additional configuration for using the AI security managed rule group,
    # `AWSManagedRulesAISecurityRuleSet`. Use this to specify whether the
    # rule group uses Amazon Bedrock Guardrails to inspect web requests, or
    # web requests and responses.
    #
    # For information about the Amazon Web Services Managed Rules rule
    # groups, see [Amazon Web Services Managed Rules rule groups
    # list](https://docs.aws.amazon.com/waf/latest/developerguide/aws-managed-rule-groups-list)
    # in the *WAF Developer Guide*.
    member aws_managed_rules_ai_security_rule_set : AWS::WAFV2::AWSManagedRulesAISecurityRuleSet, "AWSManagedRulesAISecurityRuleSet"

    define_shape_methods
  end

  # A rule statement used to run the rules that are defined in a managed
  # rule group. To use this, provide the vendor name and the name of the
  # rule group in this statement. You can retrieve the required names by
  # calling ListAvailableManagedRuleGroups.
  #
  # You cannot nest a `ManagedRuleGroupStatement`, for example for use
  # inside a `NotStatement` or `OrStatement`. You cannot use a managed rule
  # group inside another rule group. You can only reference a managed rule
  # group as a top-level statement within a rule that you define in a web
  # ACL.
  #
  # **Note:**
  #
  # You are charged additional fees when you use the WAF Bot Control managed
  # rule group `AWSManagedRulesBotControlRuleSet`, the WAF Fraud Control
  # account takeover prevention (ATP) managed rule group
  # `AWSManagedRulesATPRuleSet`, or the WAF Fraud Control account creation
  # fraud prevention (ACFP) managed rule group `AWSManagedRulesACFPRuleSet`.
  # For more information, see [WAF
  # Pricing](http://aws.amazon.com/waf/pricing/).
  class ManagedRuleGroupStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the managed rule group vendor. You use this, along with
    # the rule group name, to identify a rule group.
    member vendor_name : ::String, "VendorName", required: true

    # **Required.**
    # The name of the managed rule group. You use this, along with the
    # vendor name, to identify the rule group.
    member name : ::String, "Name", required: true

    # The version of the managed rule group to use. If you specify this, the
    # version setting is fixed until you change it. If you don't specify
    # this, WAF uses the vendor's default version, and then keeps the
    # version at the vendor's default when the vendor updates the managed
    # rule group settings.
    member version : ::String, "Version"

    # Rules in the referenced rule group whose actions are set to `Count`.
    #
    # **Note:**
    #
    # Instead of this option, use `RuleActionOverrides`. It accepts any
    # valid action setting, including `Count`.
    member excluded_rules : ::Array(AWS::WAFV2::ExcludedRule), "ExcludedRules"

    # An optional nested statement that narrows the scope of the web
    # requests that are evaluated by the managed rule group. Requests are
    # only evaluated by the rule group if they match the scope-down
    # statement. You can use any nestable Statement in the scope-down
    # statement, and you can nest statements at any level, the same as you
    # can for a rule statement.
    member scope_down_statement : AWS::WAFV2::Statement, "ScopeDownStatement"

    # Additional information that's used by a managed rule group. Many
    # managed rule groups don't require this.
    #
    # The rule groups used for intelligent threat mitigation require
    # additional configuration:
    #
    # - Use the `AWSManagedRulesACFPRuleSet` configuration object to
    #   configure the account creation fraud prevention managed rule group.
    #   The configuration includes the registration and sign-up pages of
    #   your application and the locations in the account creation request
    #   payload of data, such as the user email and phone number fields.
    # - Use the `AWSManagedRulesAISecurityRuleSet` configuration object to
    #   configure the AI security managed rule group. The configuration
    #   specifies whether the rule group uses Amazon Bedrock Guardrails to
    #   inspect web requests, or web requests and responses, and the IAM
    #   role that WAF uses to call Amazon Bedrock Guardrails.
    # - Use the `AWSManagedRulesAntiDDoSRuleSet` configuration object to
    #   configure the anti-DDoS managed rule group. The configuration
    #   includes the sensitivity levels to use in the rules that typically
    #   block and challenge requests that might be participating in DDoS
    #   attacks and the specification to use to indicate whether a request
    #   can handle a silent browser challenge.
    # - Use the `AWSManagedRulesATPRuleSet` configuration object to
    #   configure the account takeover prevention managed rule group. The
    #   configuration includes the sign-in page of your application and the
    #   locations in the login request payload of data such as the username
    #   and password.
    # - Use the `AWSManagedRulesBotControlRuleSet` configuration object to
    #   configure the protection level that you want the Bot Control rule
    #   group to use.
    member managed_rule_group_configs : ::Array(AWS::WAFV2::ManagedRuleGroupConfig), "ManagedRuleGroupConfigs"

    # Action settings to use in the place of the rule actions that are
    # configured inside the rule group. You specify one override for each
    # rule whose action you want to change.
    #
    # **Note:**
    #
    # Verify the rule names in your overrides carefully. With managed rule
    # groups, WAF silently ignores any override that uses an invalid rule
    # name. With customer-owned rule groups, invalid rule names in your
    # overrides will cause web ACL updates to fail. An invalid rule name is
    # any name that doesn't exactly match the case-sensitive name of an
    # existing rule in the rule group.
    #
    # You can use overrides for testing, for example you can override all of
    # rule actions to `Count` and then monitor the resulting count metrics
    # to understand how the rule group would handle your web traffic. You
    # can also permanently override some or all actions, to modify how the
    # rule group manages your web traffic.
    member rule_action_overrides : ::Array(AWS::WAFV2::RuleActionOverride), "RuleActionOverrides"

    define_shape_methods
  end

  # High-level information about a managed rule group, returned by
  # ListAvailableManagedRuleGroups. This provides information like the name
  # and vendor name, that you provide when you add a
  # ManagedRuleGroupStatement to a web ACL. Managed rule groups include
  # Amazon Web Services Managed Rules rule groups and Amazon Web Services
  # Marketplace managed rule groups. To use any Amazon Web Services
  # Marketplace managed rule group, first subscribe to the rule group
  # through Amazon Web Services Marketplace.
  class ManagedRuleGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the managed rule group vendor. You use this, along with
    # the rule group name, to identify a rule group.
    member vendor_name : ::String, "VendorName"

    # The name of the managed rule group. You use this, along with the
    # vendor name, to identify the rule group.
    member name : ::String, "Name"

    # Indicates whether the managed rule group is versioned. If it is, you
    # can retrieve the versions list by calling
    # ListAvailableManagedRuleGroupVersions.
    member versioning_supported : ::Bool, "VersioningSupported", default: false

    # The description of the managed rule group, provided by Amazon Web
    # Services Managed Rules or the Amazon Web Services Marketplace seller
    # who manages it.
    member description : ::String, "Description"

    define_shape_methods
  end

  # Describes a single version of a managed rule group.
  class ManagedRuleGroupVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version name.
    member name : ::String, "Name"

    # The date and time that the managed rule group owner updated the rule
    # group version information.
    member last_update_timestamp : ::Time, "LastUpdateTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A set of rules that is managed by Amazon Web Services and Amazon Web
  # Services Marketplace sellers to provide versioned managed rule groups
  # for customers of WAF.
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
  class ManagedRuleSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the managed rule set. You use this, along with the rule
    # set ID, to identify the rule set.
    #
    # This name is assigned to the corresponding managed rule group, which
    # your customers can access and use.
    member name : ::String, "Name", required: true

    # **Required.**
    # A unique identifier for the managed rule set. The ID is returned in
    # the responses to commands like `list`. You provide it to operations
    # like `get` and `update`.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the entity.
    member arn : ::String, "ARN", required: true

    # A description of the set that helps with identification.
    member description : ::String, "Description"

    # The versions of this managed rule set that are available for use by
    # customers.
    member published_versions : ::Hash(::String, AWS::WAFV2::ManagedRuleSetVersion), "PublishedVersions"

    # The version that you would like your customers to use.
    member recommended_version : ::String, "RecommendedVersion"

    # The label namespace prefix for the managed rule groups that are
    # offered to customers from this managed rule set. All labels that are
    # added by rules in the managed rule group have this prefix.
    #
    # - The syntax for the label namespace prefix for a managed rule group
    #   is the following: `awswaf:managed::`:
    # - When a rule with a label matches a web request, WAF adds the fully
    #   qualified label to the request. A fully qualified label is made up
    #   of the label namespace from the rule group or web ACL where the rule
    #   is defined and the label from the rule, separated by a colon: `:`
    member label_namespace : ::String, "LabelNamespace"

    define_shape_methods
  end

  # High-level information for a managed rule set.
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
  class ManagedRuleSetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the managed rule set. You use this, along with the rule
    # set ID, to identify the rule set.
    #
    # This name is assigned to the corresponding managed rule group, which
    # your customers can access and use.
    member name : ::String, "Name"

    # A unique identifier for the managed rule set. The ID is returned in
    # the responses to commands like `list`. You provide it to operations
    # like `get` and `update`.
    member id : ::String, "Id"

    # A description of the set that helps with identification.
    member description : ::String, "Description"

    # A token used for optimistic locking. WAF returns a token to your `get`
    # and `list` requests, to mark the state of the entity at the time of
    # the request. To make changes to the entity associated with the token,
    # you provide the token to operations like `update` and `delete`. WAF
    # uses the token to ensure that no changes have been made to the entity
    # since you last retrieved it. If a change has been made, the update
    # fails with a `WAFOptimisticLockException`. If this happens, perform
    # another `get`, and use the new token returned by that operation.
    member lock_token : ::String, "LockToken"

    # The Amazon Resource Name (ARN) of the entity.
    member arn : ::String, "ARN"

    # The label namespace prefix for the managed rule groups that are
    # offered to customers from this managed rule set. All labels that are
    # added by rules in the managed rule group have this prefix.
    #
    # - The syntax for the label namespace prefix for a managed rule group
    #   is the following: `awswaf:managed::`:
    # - When a rule with a label matches a web request, WAF adds the fully
    #   qualified label to the request. A fully qualified label is made up
    #   of the label namespace from the rule group or web ACL where the rule
    #   is defined and the label from the rule, separated by a colon: `:`
    member label_namespace : ::String, "LabelNamespace"

    define_shape_methods
  end

  # Information for a single version of a managed rule set.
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
  class ManagedRuleSetVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the vendor rule group that's used to
    # define the published version of your managed rule group.
    member associated_rule_group_arn : ::String, "AssociatedRuleGroupArn"

    # The web ACL capacity units (WCUs) required for this rule group.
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
    member capacity : ::Int64, "Capacity"

    # The amount of time you expect this version of your managed rule group
    # to last, in days.
    member forecasted_lifetime : ::Int32, "ForecastedLifetime"

    # The time that you first published this version.
    #
    # Times are in Coordinated Universal Time (UTC) format. UTC format
    # includes the special designator, Z. For example, "2016-09-27T14:50Z".
    member publish_timestamp : ::Time, "PublishTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The last time that you updated this version.
    #
    # Times are in Coordinated Universal Time (UTC) format. UTC format
    # includes the special designator, Z. For example, "2016-09-27T14:50Z".
    member last_update_timestamp : ::Time, "LastUpdateTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time that this version is set to expire.
    #
    # Times are in Coordinated Universal Time (UTC) format. UTC format
    # includes the special designator, Z. For example, "2016-09-27T14:50Z".
    member expiry_timestamp : ::Time, "ExpiryTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::MapMatchScope, MapMatchScope,
    {All, "ALL", ""},
    {Key, "KEY", ""},
    {Value, "VALUE", ""},
  )

  # Inspect the HTTP method of the web request. The method indicates the
  # type of operation that the request is asking the origin to perform.
  #
  # This is used in the FieldToMatch specification for some web request
  # component types.
  #
  # JSON specification: `"Method": {}`
  class Method
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Information for a release of the mobile SDK, including release notes and
  # tags.
  #
  # The mobile SDK is not generally available. Customers who have access to
  # the mobile SDK can use it to establish and manage WAF tokens for use in
  # HTTP(S) requests from a mobile device to WAF. For more information, see
  # [WAF client application
  # integration](https://docs.aws.amazon.com/waf/latest/developerguide/waf-application-integration.html)
  # in the *WAF Developer Guide*.
  class MobileSdkRelease
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The release version.
    member release_version : ::String, "ReleaseVersion"

    # The timestamp of the release.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    # Notes describing the release.
    member release_notes : ::String, "ReleaseNotes"

    # Tags that are associated with the release.
    member tags : ::Array(AWS::WAFV2::Tag), "Tags"

    define_shape_methods
  end

  # The monetization configuration for a web ACL or rule group. Specifies
  # the payment settlement options (self-managed crypto wallets in
  # `CryptoConfig`, a connected account in `ConnectedAccountConfigs`, or
  # both) and the currency mode for artificial intelligence (AI) bot
  # monetization. You must provide this configuration when any rule in the
  # web ACL or rule group uses the `Monetize` action.
  class MonetizationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The cryptocurrency payment configuration, including the blockchain
    # networks and wallet addresses where you receive payments.
    member crypto_config : AWS::WAFV2::CryptoConfig, "CryptoConfig"

    # The connected account configurations for settling AI bot payments
    # through a connected account with a supported third-party payment
    # provider (Stripe), as an alternative to the self-managed wallets in
    # `CryptoConfig`. You can provide `CryptoConfig`,
    # `ConnectedAccountConfigs`, or both; however, a given blockchain
    # network (chain) can be used by only one of them. Currently supports
    # exactly one connected account.
    member connected_account_configs : ::Array(AWS::WAFV2::ConnectedAccountConfig), "ConnectedAccountConfigs"

    # Specifies whether the configuration uses real or test currency. If not
    # specified, defaults to `REAL`. Connected account configurations
    # support production settlement only; `TEST` is not supported when
    # `ConnectedAccountConfigs` is present.
    #
    # Valid values:
    #
    # - `REAL` - Settle payments in USDC on production blockchain networks
    #   (Base, Solana).
    # - `TEST` - Settle on testnet networks (Base Sepolia, Solana Devnet)
    #   with tokens that have no monetary value.
    member currency_mode : (AWS::WAFV2::CurrencyMode | ::String), "CurrencyMode", converter: AWS::WAFV2::Converters::CurrencyMode

    define_shape_methods
  end

  # A filter for narrowing monetization statistics and settlement record
  # results. Specify a filter name and one or more values to match.
  #
  # Filter behavior:
  #
  # - Multiple values within one filter: OR (match any)
  # - Multiple filters: AND (all must match)
  # - No duplicate filter names allowed (rejected with error)
  # - Duplicate values within a filter are silently deduplicated
  # - If no `CurrencyMode` filter is specified, defaults to `REAL`
  class MonetizationFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The filter name. Format: Key is a string, Value is a list of strings.
    #
    # Enum-restricted (invalid values rejected):
    #
    # - `CurrencyMode`: `REAL`, `TEST`
    # - `ChainName`: `BASE`, `SOLANA`, `BASE_SEPOLIA`, `SOLANA_DEVNET`
    # - `SettlementStatus`: `SETTLED`, `PENDING`, `FAILED`, `SERVICE_ERROR`,
    #   `SKIPPED_ORIGIN_ERROR`, `DUPLICATE`
    # - `HttpSourceName`: `CF`, `ALB`, `APIGW`, `APPRUNNER`, `COGNITO`,
    #   `VERIFIED_ACCESS`
    #
    # ARN-validated:
    #
    # - `WebACLArn`: valid WAFv2 web ACL ARN
    #
    # Free-text (any string up to 256 chars):
    #
    # - `SourceName`: The name of the bot. Populated from Bot Control
    #   verified bot labels.
    # - `SourceCategory`: The category classification of the bot. From Bot
    #   Control categorization.
    # - `Intent`: The declared intent of the bot request.
    # - `Organization`: The organization operating the bot.
    # - `UriPathPrefix`: The URI path of the request that was monetized.
    # - `RequestId`: The WAF request ID associated with the transaction.
    #   Matches the requestId in WAF logs. Pattern: `^[a-zA-Z0-9:._\-=+/]+$`
    # - `TransactionId`: The blockchain transaction identifier. Pattern:
    #   `^[a-zA-Z0-9:._\-=+/]+$`
    # - `TerminatingRuleName`: The name of the WAF rule that triggered the
    #   Monetize action.
    # - `PayerAddress`: The blockchain wallet address of the paying client.
    #   Pattern: `^[a-zA-Z0-9:._\-=+/]+$`
    # - `HttpSourceId`: The identifier of the Amazon Web Services resource
    #   associated with the web ACL (for example, CloudFront distribution
    #   ID).
    member name : ::String, "Name", required: true

    # **Required.**
    # The values to filter on. Specify as a list of strings. Results match
    # any of the specified values (OR logic). Duplicate values are silently
    # deduplicated. Maximum: 20 values per filter.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  # Specifies the monetize action settings for a rule. When WAF applies this
  # action, it returns an HTTP 402 Payment Required response containing
  # pricing information that the requesting client uses to complete payment
  # and gain access to the resource. This is a terminating action-if the
  # client does not complete the 402 payment flow, the request is blocked.
  # This action is available only for web ACLs associated with Amazon
  # CloudFront distributions. You must configure a `MonetizationConfig` on
  # the web ACL or rule group before adding rules that use this action. You
  # cannot use the Monetize action for rate-based rules.
  class MonetizeAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An integer multiplier applied to the base price defined in the web
    # ACL's `MonetizationConfig`. The effective price for the request is the
    # base price multiplied by this value. Specify as a string. Valid
    # values: 1 to 100.
    member price_multiplier : ::String, "PriceMultiplier"

    define_shape_methods
  end

  # Specifies that WAF should do nothing. This is used for the
  # `OverrideAction` setting on a Rule when the rule uses a rule group
  # reference statement.
  #
  # This is used in the context of other settings, for example to specify
  # values for RuleAction and web ACL DefaultAction.
  #
  # JSON specification: `"None": {}`
  class NoneAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A logical rule statement used to negate the results of another rule
  # statement. You provide one Statement within the `NotStatement`.
  class NotStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The statement to negate. You can use any statement that can be nested.
    member statement : AWS::WAFV2::Statement, "Statement", required: true

    define_shape_methods
  end

  # Configures the level of DDoS protection that applies to web ACLs
  # associated with Application Load Balancers.
  class OnSourceDDoSProtectionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The level of DDoS protection that applies to web ACLs associated with
    # Application Load Balancers. `ACTIVE_UNDER_DDOS` protection is enabled
    # by default whenever a web ACL is associated with an Application Load
    # Balancer. In the event that an Application Load Balancer experiences
    # high-load conditions or suspected DDoS attacks, the
    # `ACTIVE_UNDER_DDOS` protection automatically rate limits traffic from
    # known low reputation sources without disrupting Application Load
    # Balancer availability. `ALWAYS_ON` protection provides constant,
    # always-on monitoring of known low reputation sources for suspected
    # DDoS attacks. While this provides a higher level of protection, there
    # may be potential impacts on legitimate traffic.
    member alb_low_reputation_mode : (AWS::WAFV2::LowReputationMode | ::String), "ALBLowReputationMode", converter: AWS::WAFV2::Converters::LowReputationMode, required: true

    define_shape_methods
  end

  # A logical rule statement used to combine other rule statements with OR
  # logic. You provide more than one Statement within the `OrStatement`.
  class OrStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The statements to combine with OR logic. You can use any statements
    # that can be nested.
    member statements : ::Array(AWS::WAFV2::Statement), "Statements", required: true

    define_shape_methods
  end

  # The action to use in the place of the action that results from the rule
  # group evaluation. Set the override action to none to leave the result of
  # the rule group alone. Set it to count to override the result to count
  # only.
  #
  # You can only use this for rule statements that reference a rule group,
  # like `RuleGroupReferenceStatement` and `ManagedRuleGroupStatement`.
  #
  # **Note:**
  #
  # This option is usually set to none. It does not affect how the rules in
  # the rule group are evaluated. If you want the rules in the rule group to
  # only count matches, do not use this and instead use the rule action
  # override option, with `Count` action, in your rule group reference
  # statement settings.
  class OverrideAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Override the rule group evaluation result to count only.
    #
    # **Note:**
    #
    # This option is usually set to none. It does not affect how the rules
    # in the rule group are evaluated. If you want the rules in the rule
    # group to only count matches, do not use this and instead use the rule
    # action override option, with `Count` action, in your rule group
    # reference statement settings.
    member count : AWS::WAFV2::CountAction, "Count"

    # Don't override the rule group evaluation result. This is the most
    # common setting.
    member none : AWS::WAFV2::NoneAction, "None"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::OversizeHandling, OversizeHandling,
    {Continue, "CONTINUE", ""},
    {Match, "MATCH", ""},
    {NoMatch, "NO_MATCH", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::ParameterExceptionField, ParameterExceptionField,
    {WebAcl, "WEB_ACL", ""},
    {RuleGroup, "RULE_GROUP", ""},
    {RegexPatternSet, "REGEX_PATTERN_SET", ""},
    {IpSet, "IP_SET", ""},
    {ManagedRuleSet, "MANAGED_RULE_SET", ""},
    {Rule, "RULE", ""},
    {ExcludedRule, "EXCLUDED_RULE", ""},
    {Statement, "STATEMENT", ""},
    {ByteMatchStatement, "BYTE_MATCH_STATEMENT", ""},
    {SqliMatchStatement, "SQLI_MATCH_STATEMENT", ""},
    {XssMatchStatement, "XSS_MATCH_STATEMENT", ""},
    {SizeConstraintStatement, "SIZE_CONSTRAINT_STATEMENT", ""},
    {GeoMatchStatement, "GEO_MATCH_STATEMENT", ""},
    {RateBasedStatement, "RATE_BASED_STATEMENT", ""},
    {RuleGroupReferenceStatement, "RULE_GROUP_REFERENCE_STATEMENT", ""},
    {RegexPatternReferenceStatement, "REGEX_PATTERN_REFERENCE_STATEMENT", ""},
    {IpSetReferenceStatement, "IP_SET_REFERENCE_STATEMENT", ""},
    {ManagedRuleSetStatement, "MANAGED_RULE_SET_STATEMENT", ""},
    {LabelMatchStatement, "LABEL_MATCH_STATEMENT", ""},
    {AndStatement, "AND_STATEMENT", ""},
    {OrStatement, "OR_STATEMENT", ""},
    {NotStatement, "NOT_STATEMENT", ""},
    {IpAddress, "IP_ADDRESS", ""},
    {IpAddressVersion, "IP_ADDRESS_VERSION", ""},
    {FieldToMatch, "FIELD_TO_MATCH", ""},
    {TextTransformation, "TEXT_TRANSFORMATION", ""},
    {SingleQueryArgument, "SINGLE_QUERY_ARGUMENT", ""},
    {SingleHeader, "SINGLE_HEADER", ""},
    {DefaultAction, "DEFAULT_ACTION", ""},
    {RuleAction, "RULE_ACTION", ""},
    {EntityLimit, "ENTITY_LIMIT", ""},
    {OverrideAction, "OVERRIDE_ACTION", ""},
    {ScopeValue, "SCOPE_VALUE", ""},
    {ResourceArn, "RESOURCE_ARN", ""},
    {ResourceType, "RESOURCE_TYPE", ""},
    {Tags, "TAGS", ""},
    {TagKeys, "TAG_KEYS", ""},
    {MetricName, "METRIC_NAME", ""},
    {FirewallManagerStatement, "FIREWALL_MANAGER_STATEMENT", ""},
    {FallbackBehavior, "FALLBACK_BEHAVIOR", ""},
    {Position, "POSITION", ""},
    {ForwardedIpConfig, "FORWARDED_IP_CONFIG", ""},
    {IpSetForwardedIpConfig, "IP_SET_FORWARDED_IP_CONFIG", ""},
    {HeaderName, "HEADER_NAME", ""},
    {CustomRequestHandling, "CUSTOM_REQUEST_HANDLING", ""},
    {ResponseContentType, "RESPONSE_CONTENT_TYPE", ""},
    {CustomResponse, "CUSTOM_RESPONSE", ""},
    {CustomResponseBody, "CUSTOM_RESPONSE_BODY", ""},
    {JsonMatchPattern, "JSON_MATCH_PATTERN", ""},
    {JsonMatchScope, "JSON_MATCH_SCOPE", ""},
    {BodyParsingFallbackBehavior, "BODY_PARSING_FALLBACK_BEHAVIOR", ""},
    {LoggingFilter, "LOGGING_FILTER", ""},
    {FilterCondition, "FILTER_CONDITION", ""},
    {ExpireTimestamp, "EXPIRE_TIMESTAMP", ""},
    {ChangePropagationStatus, "CHANGE_PROPAGATION_STATUS", ""},
    {AssociableResource, "ASSOCIABLE_RESOURCE", ""},
    {LogDestination, "LOG_DESTINATION", ""},
    {ManagedRuleGroupConfig, "MANAGED_RULE_GROUP_CONFIG", ""},
    {PayloadType, "PAYLOAD_TYPE", ""},
    {HeaderMatchPattern, "HEADER_MATCH_PATTERN", ""},
    {CookieMatchPattern, "COOKIE_MATCH_PATTERN", ""},
    {MapMatchScope, "MAP_MATCH_SCOPE", ""},
    {OversizeHandling, "OVERSIZE_HANDLING", ""},
    {ChallengeConfig, "CHALLENGE_CONFIG", ""},
    {TokenDomain, "TOKEN_DOMAIN", ""},
    {AtpRuleSetResponseInspection, "ATP_RULE_SET_RESPONSE_INSPECTION", ""},
    {AssociatedResourceType, "ASSOCIATED_RESOURCE_TYPE", ""},
    {ScopeDown, "SCOPE_DOWN", ""},
    {CustomKeys, "CUSTOM_KEYS", ""},
    {AcpRuleSetResponseInspection, "ACP_RULE_SET_RESPONSE_INSPECTION", ""},
    {DataProtectionConfig, "DATA_PROTECTION_CONFIG", ""},
    {LowReputationMode, "LOW_REPUTATION_MODE", ""},
    {MonetizationConfig, "MONETIZATION_CONFIG", ""},
    {WalletAddress, "WALLET_ADDRESS", ""},
    {PriceAmount, "PRICE_AMOUNT", ""},
    {PaymentNetwork, "PAYMENT_NETWORK", ""},
    {PreParseTextTransformation, "PRE_PARSE_TEXT_TRANSFORMATION", ""},
    {ChallengeJavascriptSdkInjectionConfig, "CHALLENGE_JAVASCRIPT_SDK_INJECTION_CONFIG", ""},
    {BedrockGuardrails, "BEDROCK_GUARDRAILS", ""},
    {RoleArn, "ROLE_ARN", ""},
  )

  # The name of the field in the request payload that contains your
  # customer's password.
  #
  # This data type is used in the `RequestInspection` and
  # `RequestInspectionACFP` data types.
  class PasswordField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the password field.
    #
    # How you specify this depends on the request inspection payload type.
    #
    # - For JSON payloads, specify the field name in JSON pointer syntax.
    #   For information about the JSON Pointer syntax, see the Internet
    #   Engineering Task Force (IETF) documentation [JavaScript Object
    #   Notation (JSON) Pointer](https://tools.ietf.org/html/rfc6901). For
    #   example, for the JSON payload `{ "form": { "password":
    #   "THE_PASSWORD" } }`, the password field specification is
    #   `/form/password`.
    # - For form encoded payload types, use the HTML form names. For
    #   example, for an HTML form with the input element named `password1`,
    #   the password field specification is `password1`.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  # Statistics about bot traffic to a specific URI path, including the path,
  # request count, percentage of total traffic, and the top bots accessing
  # that path.
  class PathStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URI path. For example, `/api/` or `/api/v1/users`.
    member path : ::String, "Path", required: true

    # **Required.**
    # The number of requests to this path within the specified time window.
    member request_count : ::Int64, "RequestCount", default: 0_i64, required: true

    # **Required.**
    # The percentage of total requests that were made to this path.
    member percentage : ::Float64, "Percentage", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    # Information about the bot filter that was applied to generate these
    # statistics. This field is only populated when you filter by bot
    # category, organization, or name.
    member source : AWS::WAFV2::FilterSource, "Source"

    # The list of top bots accessing this path, ordered by request count.
    # The number of bots included is determined by the
    # `NumberOfTopTrafficBotsPerPath` parameter in the request.
    member top_bots : ::Array(AWS::WAFV2::BotStatistics), "TopBots"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::PayloadType, PayloadType,
    {Json, "JSON", ""},
    {FormEncoded, "FORM_ENCODED", ""},
  )

  # A blockchain payment network configuration for receiving AI bot
  # monetization payments. Specifies the blockchain chain, your wallet
  # address on that chain, and the price per request.
  class PaymentNetwork
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The blockchain network for receiving payments. Production networks:
    # `BASE` (Base mainnet), `SOLANA` (Solana mainnet). Test networks:
    # `BASE_SEPOLIA` (Base Sepolia testnet), `SOLANA_DEVNET` (Solana
    # Devnet).
    member chain : (AWS::WAFV2::BlockchainChain | ::String), "Chain", converter: AWS::WAFV2::Converters::BlockchainChain, required: true

    # **Required.**
    # Your wallet address on the specified blockchain where payments are
    # sent. For EVM chains (Base, Base Sepolia), provide a valid Ethereum
    # address (42 characters including 0x prefix). For Solana chains,
    # provide a valid Base58-encoded public key (32-44 characters).
    #
    # For EVM addresses, WAF performs EIP-55 checksum validation for typo
    # detection when the address uses a mix of lower and upper case letters.
    # You can bypass this validation by providing the address in all
    # lowercase or all uppercase.
    member wallet_address : ::String, "WalletAddress", required: true

    # **Required.**
    # The price configuration for this payment network. Currently supports a
    # single price entry in USDC.
    member prices : ::Array(AWS::WAFV2::Price), "Prices", required: true

    define_shape_methods
  end

  # The name of a field in the request payload that contains part or all of
  # your customer's primary phone number.
  #
  # This data type is used in the `RequestInspectionACFP` data type.
  class PhoneNumberField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of a single primary phone number field.
    #
    # How you specify the phone number fields depends on the request
    # inspection payload type.
    #
    # - For JSON payloads, specify the field identifiers in JSON pointer
    #   syntax. For information about the JSON Pointer syntax, see the
    #   Internet Engineering Task Force (IETF) documentation [JavaScript
    #   Object Notation (JSON)
    #   Pointer](https://tools.ietf.org/html/rfc6901). For example, for the
    #   JSON payload `{ "form": { "primaryphoneline1": "THE_PHONE1",
    #   "primaryphoneline2": "THE_PHONE2", "primaryphoneline3": "THE_PHONE3"
    #   } }`, the phone number field identifiers are
    #   `/form/primaryphoneline1`, `/form/primaryphoneline2`, and
    #   `/form/primaryphoneline3`.
    # - For form encoded payload types, use the HTML form names. For
    #   example, for an HTML form with input elements named
    #   `primaryphoneline1`, `primaryphoneline2`, and `primaryphoneline3`,
    #   the phone number field identifiers are `primaryphoneline1`,
    #   `primaryphoneline2`, and `primaryphoneline3`.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::Platform, Platform,
    {Ios, "IOS", ""},
    {Android, "ANDROID", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::PositionalConstraint, PositionalConstraint,
    {Exactly, "EXACTLY", ""},
    {StartsWith, "STARTS_WITH", ""},
    {EndsWith, "ENDS_WITH", ""},
    {Contains, "CONTAINS", ""},
    {ContainsWord, "CONTAINS_WORD", ""},
  )

  # A pre-parse text transformation that normalizes the raw query string
  # before WAF parses it into individual query arguments. Pre-parse text
  # transformations are only supported when `FieldToMatch` is
  # `SingleQueryArgument` or `AllQueryArguments`.
  class PreParseTextTransformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Sets the relative processing order for the pre-parse text
    # transformations that you define. WAF processes all transformations,
    # from lowest priority value to highest, before inspecting the
    # transformed content.
    member priority : ::Int32, "Priority", default: 0, required: true

    # **Required.**
    # The type of pre-parse text transformation to apply to the raw query
    # string.
    member type_ : (AWS::WAFV2::PreParseTextTransformationType | ::String), "Type", converter: AWS::WAFV2::Converters::PreParseTextTransformationType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::PreParseTextTransformationType, PreParseTextTransformationType,
    {None, "NONE", ""},
    {UrlDecode, "URL_DECODE", ""},
    {UrlDecodeUni, "URL_DECODE_UNI", ""},
    {CombineDuplicateQueryArgsByComma, "COMBINE_DUPLICATE_QUERY_ARGS_BY_COMMA", ""},
    {ReplaceSemicolonsWithAmpersands, "REPLACE_SEMICOLONS_WITH_AMPERSANDS", ""},
  )

  # The price per request for a payment network, specifying the amount and
  # cryptocurrency.
  class Price
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The price per request as a decimal string in the specified currency.
    # Minimum: 0.001. Maximum: 999999999.999. Supports up to 3 decimal
    # places.
    member amount : ::String, "Amount", required: true

    # **Required.**
    # The cryptocurrency for payment. Currently only `USDC` is supported.
    member currency : (AWS::WAFV2::CryptoCurrency | ::String), "Currency", converter: AWS::WAFV2::Converters::CryptoCurrency, required: true

    define_shape_methods
  end

  class PutLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member logging_configuration : AWS::WAFV2::LoggingConfiguration, "LoggingConfiguration", required: true

    define_shape_methods
  end

  class PutLoggingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member logging_configuration : AWS::WAFV2::LoggingConfiguration, "LoggingConfiguration"

    define_shape_methods
  end

  class PutManagedRuleSetVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the managed rule set. You use this, along with the rule
    # set ID, to identify the rule set.
    #
    # This name is assigned to the corresponding managed rule group, which
    # your customers can access and use.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # A unique identifier for the managed rule set. The ID is returned in
    # the responses to commands like `list`. You provide it to operations
    # like `get` and `update`.
    member id : ::String, "Id", required: true

    # **Required.**
    # A token used for optimistic locking. WAF returns a token to your `get`
    # and `list` requests, to mark the state of the entity at the time of
    # the request. To make changes to the entity associated with the token,
    # you provide the token to operations like `update` and `delete`. WAF
    # uses the token to ensure that no changes have been made to the entity
    # since you last retrieved it. If a change has been made, the update
    # fails with a `WAFOptimisticLockException`. If this happens, perform
    # another `get`, and use the new token returned by that operation.
    member lock_token : ::String, "LockToken", required: true

    # The version of the named managed rule group that you'd like your
    # customers to choose, from among your version offerings.
    member recommended_version : ::String, "RecommendedVersion"

    # The versions of the named managed rule group that you want to offer to
    # your customers.
    member versions_to_publish : ::Hash(::String, AWS::WAFV2::VersionToPublish), "VersionsToPublish"

    define_shape_methods
  end

  class PutManagedRuleSetVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token used for optimistic locking. WAF returns a token to your `get`
    # and `list` requests, to mark the state of the entity at the time of
    # the request. To make changes to the entity associated with the token,
    # you provide the token to operations like `update` and `delete`. WAF
    # uses the token to ensure that no changes have been made to the entity
    # since you last retrieved it. If a change has been made, the update
    # fails with a `WAFOptimisticLockException`. If this happens, perform
    # another `get`, and use the new token returned by that operation.
    member next_lock_token : ::String, "NextLockToken"

    define_shape_methods
  end

  class PutPermissionPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the RuleGroup to which you want to
    # attach the policy.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The policy to attach to the specified rule group.
    #
    # The policy specifications must conform to the following:
    #
    # - The policy must be composed using IAM Policy version 2012-10-17.
    # - The policy must include specifications for `Effect`, `Action`, and
    #   `Principal`.
    # - `Effect` must specify `Allow`.
    # - `Action` must specify `wafv2:CreateWebACL`, `wafv2:UpdateWebACL`,
    #   and `wafv2:PutFirewallManagerRuleGroups` and may optionally specify
    #   `wafv2:GetRuleGroup`. WAF rejects any extra actions or wildcard
    #   actions in the policy.
    # - The policy must not include a `Resource` parameter.
    #
    # For more information, see [IAM
    # Policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies.html).
    member policy : ::String, "Policy", required: true

    define_shape_methods
  end

  class PutPermissionPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Inspect the query string of the web request. This is the part of a URL
  # that appears after a `?` character, if any.
  #
  # This is used in the FieldToMatch specification for some web request
  # component types.
  #
  # JSON specification: `"QueryString": {}`
  class QueryString
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::RankingSortBy, RankingSortBy,
    {Revenue, "REVENUE", ""},
    {Percentage, "PERCENTAGE", ""},
    {Name, "NAME", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::RankingStatisticType, RankingStatisticType,
    {TopSourcesByRevenue, "TOP_SOURCES_BY_REVENUE", ""},
    {TopPathsByRevenue, "TOP_PATHS_BY_REVENUE", ""},
  )

  # A rate-based rule counts incoming requests and rate limits requests when
  # they are coming at too fast a rate. The rule categorizes requests
  # according to your aggregation criteria, collects them into aggregation
  # instances, and counts and rate limits the requests for each instance.
  #
  # **Note:**
  #
  # If you change any of these settings in a rule that's currently in use,
  # the change resets the rule's rate limiting counts. This can pause the
  # rule's rate limiting activities for up to a minute.
  #
  # You can specify individual aggregation keys, like IP address or HTTP
  # method. You can also specify aggregation key combinations, like IP
  # address and HTTP method, or HTTP method, query argument, and cookie.
  #
  # Each unique set of values for the aggregation keys that you specify is a
  # separate aggregation instance, with the value from each key contributing
  # to the aggregation instance definition.
  #
  # For example, assume the rule evaluates web requests with the following
  # IP address and HTTP method values:
  #
  # - IP address 10.1.1.1, HTTP method POST
  # - IP address 10.1.1.1, HTTP method GET
  # - IP address 127.0.0.0, HTTP method POST
  # - IP address 10.1.1.1, HTTP method GET
  #
  # The rule would create different aggregation instances according to your
  # aggregation criteria, for example:
  #
  # - If the aggregation criteria is just the IP address, then each
  #   individual address is an aggregation instance, and WAF counts requests
  #   separately for each. The aggregation instances and request counts for
  #   our example would be the following: IP address 10.1.1.1: count 3
  # - IP address 127.0.0.0: count 1
  #
  # If the aggregation criteria is HTTP method, then each individual HTTP
  # method is an aggregation instance. The aggregation instances and request
  # counts for our example would be the following:
  #
  # - HTTP method POST: count 2
  # - HTTP method GET: count 2
  #
  # If the aggregation criteria is IP address and HTTP method, then each IP
  # address and each HTTP method would contribute to the combined
  # aggregation instance. The aggregation instances and request counts for
  # our example would be the following:
  #
  # - IP address 10.1.1.1, HTTP method POST: count 1
  # - IP address 10.1.1.1, HTTP method GET: count 2
  # - IP address 127.0.0.0, HTTP method POST: count 1
  #
  # For any n-tuple of aggregation keys, each unique combination of values
  # for the keys defines a separate aggregation instance, which WAF counts
  # and rate-limits individually.
  #
  # You can optionally nest another statement inside the rate-based
  # statement, to narrow the scope of the rule so that it only counts and
  # rate limits requests that match the nested statement. You can use this
  # nested scope-down statement in conjunction with your aggregation key
  # specifications or you can just count and rate limit all requests that
  # match the scope-down statement, without additional aggregation. When you
  # choose to just manage all requests that match a scope-down statement,
  # the aggregation instance is singular for the rule.
  #
  # You cannot nest a `RateBasedStatement` inside another statement, for
  # example inside a `NotStatement` or `OrStatement`. You can define a
  # `RateBasedStatement` inside a web ACL and inside a rule group.
  #
  # For additional information about the options, see [Rate limiting web
  # requests using rate-based
  # rules](https://docs.aws.amazon.com/waf/latest/developerguide/waf-rate-based-rules.html)
  # in the *WAF Developer Guide*.
  #
  # If you only aggregate on the individual IP address or forwarded IP
  # address, you can retrieve the list of IP addresses that WAF is currently
  # rate limiting for a rule through the API call
  # `GetRateBasedStatementManagedKeys`. This option is not available for
  # other aggregation configurations.
  #
  # WAF tracks and manages web requests separately for each instance of a
  # rate-based rule that you use. For example, if you provide the same
  # rate-based rule settings in two web ACLs, each of the two rule
  # statements represents a separate instance of the rate-based rule and
  # gets its own tracking and management by WAF. If you define a rate-based
  # rule inside a rule group, and then use that rule group in multiple
  # places, each use creates a separate instance of the rate-based rule that
  # gets its own tracking and management by WAF.
  class RateBasedStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The limit on requests during the specified evaluation window for a
    # single aggregation instance for the rate-based rule. If the rate-based
    # statement includes a `ScopeDownStatement`, this limit is applied only
    # to the requests that match the statement.
    #
    # Examples:
    #
    # - If you aggregate on just the IP address, this is the limit on
    #   requests from any single IP address.
    # - If you aggregate on the HTTP method and the query argument name
    #   "city", then this is the limit on requests for any single method,
    #   city pair.
    member limit : ::Int64, "Limit", required: true

    # **Required.**
    # Setting that indicates how to aggregate the request counts.
    #
    # **Note:**
    #
    # Web requests that are missing any of the components specified in the
    # aggregation keys are omitted from the rate-based rule evaluation and
    # handling.
    #
    # - `CONSTANT` - Count and limit the requests that match the rate-based
    #   rule's scope-down statement. With this option, the counted requests
    #   aren't further aggregated. The scope-down statement is the only
    #   specification used. When the count of all requests that satisfy the
    #   scope-down statement goes over the limit, WAF applies the rule
    #   action to all requests that satisfy the scope-down statement. With
    #   this option, you must configure the `ScopeDownStatement` property.
    # - `CUSTOM_KEYS` - Aggregate the request counts using one or more web
    #   request components as the aggregate keys. With this option, you must
    #   specify the aggregate keys in the `CustomKeys` property. To
    #   aggregate on only the IP address or only the forwarded IP address,
    #   don't use custom keys. Instead, set the aggregate key type to `IP`
    #   or `FORWARDED_IP`.
    # - `FORWARDED_IP` - Aggregate the request counts on the first IP
    #   address in an HTTP header. With this option, you must specify the
    #   header to use in the `ForwardedIPConfig` property. To aggregate on a
    #   combination of the forwarded IP address with other aggregate keys,
    #   use `CUSTOM_KEYS`.
    # - `IP` - Aggregate the request counts on the IP address from the web
    #   request origin. To aggregate on a combination of the IP address with
    #   other aggregate keys, use `CUSTOM_KEYS`.
    member aggregate_key_type : (AWS::WAFV2::RateBasedStatementAggregateKeyType | ::String), "AggregateKeyType", converter: AWS::WAFV2::Converters::RateBasedStatementAggregateKeyType, required: true

    # The amount of time, in seconds, that WAF should include in its request
    # counts, looking back from the current time. For example, for a setting
    # of 120, when WAF checks the rate, it counts the requests for the 2
    # minutes immediately preceding the current time. Valid settings are 60,
    # 120, 300, and 600.
    #
    # This setting doesn't determine how often WAF checks the rate, but how
    # far back it looks each time it checks. WAF checks the rate about every
    # 10 seconds.
    #
    # Default: `300` (5 minutes)
    member evaluation_window_sec : ::Int64, "EvaluationWindowSec", default: 0_i64

    # An optional nested statement that narrows the scope of the web
    # requests that are evaluated and managed by the rate-based statement.
    # When you use a scope-down statement, the rate-based rule only tracks
    # and rate limits requests that match the scope-down statement. You can
    # use any nestable Statement in the scope-down statement, and you can
    # nest statements at any level, the same as you can for a rule
    # statement.
    member scope_down_statement : AWS::WAFV2::Statement, "ScopeDownStatement"

    # The configuration for inspecting IP addresses in an HTTP header that
    # you specify, instead of using the IP address that's reported by the
    # web request origin. Commonly, this is the X-Forwarded-For (XFF)
    # header, but you can specify any header name.
    #
    # **Note:**
    #
    # If the specified header isn't present in the request, WAF doesn't
    # apply the rule to the web request at all.
    #
    # This is required if you specify a forwarded IP in the rule's aggregate
    # key settings.
    member forwarded_ip_config : AWS::WAFV2::ForwardedIPConfig, "ForwardedIPConfig"

    # Specifies the aggregate keys to use in a rate-base rule.
    member custom_keys : ::Array(AWS::WAFV2::RateBasedStatementCustomKey), "CustomKeys"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::RateBasedStatementAggregateKeyType, RateBasedStatementAggregateKeyType,
    {Ip, "IP", ""},
    {ForwardedIp, "FORWARDED_IP", ""},
    {CustomKeys, "CUSTOM_KEYS", ""},
    {Constant, "CONSTANT", ""},
  )

  # Specifies a single custom aggregate key for a rate-base rule.
  #
  # **Note:**
  #
  # Web requests that are missing any of the components specified in the
  # aggregation keys are omitted from the rate-based rule evaluation and
  # handling.
  class RateBasedStatementCustomKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Use the value of a header in the request as an aggregate key. Each
    # distinct value in the header contributes to the aggregation instance.
    # If you use a single header as your custom key, then each value fully
    # defines an aggregation instance.
    member header : AWS::WAFV2::RateLimitHeader, "Header"

    # Use the value of a cookie in the request as an aggregate key. Each
    # distinct value in the cookie contributes to the aggregation instance.
    # If you use a single cookie as your custom key, then each value fully
    # defines an aggregation instance.
    member cookie : AWS::WAFV2::RateLimitCookie, "Cookie"

    # Use the specified query argument as an aggregate key. Each distinct
    # value for the named query argument contributes to the aggregation
    # instance. If you use a single query argument as your custom key, then
    # each value fully defines an aggregation instance.
    member query_argument : AWS::WAFV2::RateLimitQueryArgument, "QueryArgument"

    # Use the request's query string as an aggregate key. Each distinct
    # string contributes to the aggregation instance. If you use just the
    # query string as your custom key, then each string fully defines an
    # aggregation instance.
    member query_string : AWS::WAFV2::RateLimitQueryString, "QueryString"

    # Use the request's HTTP method as an aggregate key. Each distinct HTTP
    # method contributes to the aggregation instance. If you use just the
    # HTTP method as your custom key, then each method fully defines an
    # aggregation instance.
    member http_method : AWS::WAFV2::RateLimitHTTPMethod, "HTTPMethod"

    # Use the first IP address in an HTTP header as an aggregate key. Each
    # distinct forwarded IP address contributes to the aggregation instance.
    #
    # When you specify an IP or forwarded IP in the custom key settings, you
    # must also specify at least one other key to use. You can aggregate on
    # only the forwarded IP address by specifying `FORWARDED_IP` in your
    # rate-based statement's `AggregateKeyType`.
    #
    # With this option, you must specify the header to use in the rate-based
    # rule's `ForwardedIPConfig` property.
    member forwarded_ip : AWS::WAFV2::RateLimitForwardedIP, "ForwardedIP"

    # Use the request's originating IP address as an aggregate key. Each
    # distinct IP address contributes to the aggregation instance.
    #
    # When you specify an IP or forwarded IP in the custom key settings, you
    # must also specify at least one other key to use. You can aggregate on
    # only the IP address by specifying `IP` in your rate-based statement's
    # `AggregateKeyType`.
    member ip : AWS::WAFV2::RateLimitIP, "IP"

    # Use the specified label namespace as an aggregate key. Each distinct
    # fully qualified label name that has the specified label namespace
    # contributes to the aggregation instance. If you use just one label
    # namespace as your custom key, then each label name fully defines an
    # aggregation instance.
    #
    # This uses only labels that have been added to the request by rules
    # that are evaluated before this rate-based rule in the web ACL.
    #
    # For information about label namespaces and names, see [Label syntax
    # and naming
    # requirements](https://docs.aws.amazon.com/waf/latest/developerguide/waf-rule-label-requirements.html)
    # in the *WAF Developer Guide*.
    member label_namespace : AWS::WAFV2::RateLimitLabelNamespace, "LabelNamespace"

    # Use the request's URI path as an aggregate key. Each distinct URI path
    # contributes to the aggregation instance. If you use just the URI path
    # as your custom key, then each URI path fully defines an aggregation
    # instance.
    member uri_path : AWS::WAFV2::RateLimitUriPath, "UriPath"

    # Use the request's JA3 fingerprint as an aggregate key. If you use a
    # single JA3 fingerprint as your custom key, then each value fully
    # defines an aggregation instance.
    member ja3_fingerprint : AWS::WAFV2::RateLimitJA3Fingerprint, "JA3Fingerprint"

    # Use the request's JA4 fingerprint as an aggregate key. If you use a
    # single JA4 fingerprint as your custom key, then each value fully
    # defines an aggregation instance.
    member ja4_fingerprint : AWS::WAFV2::RateLimitJA4Fingerprint, "JA4Fingerprint"

    # Use an Autonomous System Number (ASN) derived from the request's
    # originating or forwarded IP address as an aggregate key. Each distinct
    # ASN contributes to the aggregation instance.
    member asn : AWS::WAFV2::RateLimitAsn, "ASN"

    define_shape_methods
  end

  # The set of IP addresses that are currently blocked for a
  # RateBasedStatement. This is only available for rate-based rules that
  # aggregate on just the IP address, with the `AggregateKeyType` set to
  # `IP` or `FORWARDED_IP`.
  #
  # A rate-based rule applies its rule action to requests from IP addresses
  # that are in the rule's managed keys list and that match the rule's
  # scope-down statement. When a rule has no scope-down statement, it
  # applies the action to all requests from the IP addresses that are in the
  # list. The rule applies its rule action to rate limit the matching
  # requests. The action is usually Block but it can be any valid rule
  # action except for Allow.
  #
  # The maximum number of IP addresses that can be rate limited by a single
  # rate-based rule instance is 10,000. If more than 10,000 addresses exceed
  # the rate limit, WAF limits those with the highest rates.
  class RateBasedStatementManagedKeysIPSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version of the IP addresses, either `IPV4` or `IPV6`.
    member ip_address_version : (AWS::WAFV2::IPAddressVersion | ::String), "IPAddressVersion", converter: AWS::WAFV2::Converters::IPAddressVersion

    # The IP addresses that are currently blocked.
    member addresses : ::Array(::String), "Addresses"

    define_shape_methods
  end

  # Specifies an Autonomous System Number (ASN) derived from the request's
  # originating or forwarded IP address as an aggregate key for a rate-based
  # rule. Each distinct ASN contributes to the aggregation instance. If you
  # use a single ASN as your custom key, then each ASN fully defines an
  # aggregation instance.
  class RateLimitAsn
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Specifies a cookie as an aggregate key for a rate-based rule. Each
  # distinct value in the cookie contributes to the aggregation instance. If
  # you use a single cookie as your custom key, then each value fully
  # defines an aggregation instance.
  class RateLimitCookie
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the cookie to use.
    member name : ::String, "Name", required: true

    # **Required.**
    # Text transformations eliminate some of the unusual formatting that
    # attackers use in web requests in an effort to bypass detection. Text
    # transformations are used in rule match statements, to transform the
    # `FieldToMatch` request component before inspecting it, and they're
    # used in rate-based rule statements, to transform request components
    # before using them as custom aggregation keys. If you specify one or
    # more transformations to apply, WAF performs all transformations on the
    # specified content, starting from the lowest priority setting, and then
    # uses the transformed component contents.
    member text_transformations : ::Array(AWS::WAFV2::TextTransformation), "TextTransformations", required: true

    define_shape_methods
  end

  # Specifies the first IP address in an HTTP header as an aggregate key for
  # a rate-based rule. Each distinct forwarded IP address contributes to the
  # aggregation instance.
  #
  # This setting is used only in the `RateBasedStatementCustomKey`
  # specification of a rate-based rule statement. When you specify an IP or
  # forwarded IP in the custom key settings, you must also specify at least
  # one other key to use. You can aggregate on only the forwarded IP address
  # by specifying `FORWARDED_IP` in your rate-based statement's
  # `AggregateKeyType`.
  #
  # This data type supports using the forwarded IP address in the web
  # request aggregation for a rate-based rule, in
  # `RateBasedStatementCustomKey`. The JSON specification for using the
  # forwarded IP address doesn't explicitly use this data type.
  #
  # JSON specification: `"ForwardedIP": {}`
  #
  # When you use this specification, you must also configure the forwarded
  # IP address in the rate-based statement's `ForwardedIPConfig`.
  class RateLimitForwardedIP
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Specifies the request's HTTP method as an aggregate key for a rate-based
  # rule. Each distinct HTTP method contributes to the aggregation instance.
  # If you use just the HTTP method as your custom key, then each method
  # fully defines an aggregation instance.
  #
  # JSON specification: `"RateLimitHTTPMethod": {}`
  class RateLimitHTTPMethod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Specifies a header as an aggregate key for a rate-based rule. Each
  # distinct value in the header contributes to the aggregation instance. If
  # you use a single header as your custom key, then each value fully
  # defines an aggregation instance.
  class RateLimitHeader
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the header to use.
    member name : ::String, "Name", required: true

    # **Required.**
    # Text transformations eliminate some of the unusual formatting that
    # attackers use in web requests in an effort to bypass detection. Text
    # transformations are used in rule match statements, to transform the
    # `FieldToMatch` request component before inspecting it, and they're
    # used in rate-based rule statements, to transform request components
    # before using them as custom aggregation keys. If you specify one or
    # more transformations to apply, WAF performs all transformations on the
    # specified content, starting from the lowest priority setting, and then
    # uses the transformed component contents.
    member text_transformations : ::Array(AWS::WAFV2::TextTransformation), "TextTransformations", required: true

    define_shape_methods
  end

  # Specifies the IP address in the web request as an aggregate key for a
  # rate-based rule. Each distinct IP address contributes to the aggregation
  # instance.
  #
  # This setting is used only in the `RateBasedStatementCustomKey`
  # specification of a rate-based rule statement. To use this in the custom
  # key settings, you must specify at least one other key to use, along with
  # the IP address. To aggregate on only the IP address, in your rate-based
  # statement's `AggregateKeyType`, specify `IP`.
  #
  # JSON specification: `"RateLimitIP": {}`
  class RateLimitIP
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Use the request's JA3 fingerprint derived from the TLS Client Hello of
  # an incoming request as an aggregate key. If you use a single JA3
  # fingerprint as your custom key, then each value fully defines an
  # aggregation instance.
  class RateLimitJA3Fingerprint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The match status to assign to the web request if there is insufficient
    # TSL Client Hello information to compute the JA3 fingerprint.
    #
    # You can specify the following fallback behaviors:
    #
    # - `MATCH` - Treat the web request as matching the rule statement. WAF
    #   applies the rule action to the request.
    # - `NO_MATCH` - Treat the web request as not matching the rule
    #   statement.
    member fallback_behavior : (AWS::WAFV2::FallbackBehavior | ::String), "FallbackBehavior", converter: AWS::WAFV2::Converters::FallbackBehavior, required: true

    define_shape_methods
  end

  # Use the request's JA4 fingerprint derived from the TLS Client Hello of
  # an incoming request as an aggregate key. If you use a single JA4
  # fingerprint as your custom key, then each value fully defines an
  # aggregation instance.
  class RateLimitJA4Fingerprint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The match status to assign to the web request if there is insufficient
    # TSL Client Hello information to compute the JA4 fingerprint.
    #
    # You can specify the following fallback behaviors:
    #
    # - `MATCH` - Treat the web request as matching the rule statement. WAF
    #   applies the rule action to the request.
    # - `NO_MATCH` - Treat the web request as not matching the rule
    #   statement.
    member fallback_behavior : (AWS::WAFV2::FallbackBehavior | ::String), "FallbackBehavior", converter: AWS::WAFV2::Converters::FallbackBehavior, required: true

    define_shape_methods
  end

  # Specifies a label namespace to use as an aggregate key for a rate-based
  # rule. Each distinct fully qualified label name that has the specified
  # label namespace contributes to the aggregation instance. If you use just
  # one label namespace as your custom key, then each label name fully
  # defines an aggregation instance.
  #
  # This uses only labels that have been added to the request by rules that
  # are evaluated before this rate-based rule in the web ACL.
  #
  # For information about label namespaces and names, see [Label syntax and
  # naming
  # requirements](https://docs.aws.amazon.com/waf/latest/developerguide/waf-rule-label-requirements.html)
  # in the *WAF Developer Guide*.
  class RateLimitLabelNamespace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The namespace to use for aggregation.
    member namespace : ::String, "Namespace", required: true

    define_shape_methods
  end

  # Specifies a query argument in the request as an aggregate key for a
  # rate-based rule. Each distinct value for the named query argument
  # contributes to the aggregation instance. If you use a single query
  # argument as your custom key, then each value fully defines an
  # aggregation instance.
  class RateLimitQueryArgument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the query argument to use.
    member name : ::String, "Name", required: true

    # **Required.**
    # Text transformations eliminate some of the unusual formatting that
    # attackers use in web requests in an effort to bypass detection. Text
    # transformations are used in rule match statements, to transform the
    # `FieldToMatch` request component before inspecting it, and they're
    # used in rate-based rule statements, to transform request components
    # before using them as custom aggregation keys. If you specify one or
    # more transformations to apply, WAF performs all transformations on the
    # specified content, starting from the lowest priority setting, and then
    # uses the transformed component contents.
    member text_transformations : ::Array(AWS::WAFV2::TextTransformation), "TextTransformations", required: true

    define_shape_methods
  end

  # Specifies the request's query string as an aggregate key for a
  # rate-based rule. Each distinct string contributes to the aggregation
  # instance. If you use just the query string as your custom key, then each
  # string fully defines an aggregation instance.
  class RateLimitQueryString
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Text transformations eliminate some of the unusual formatting that
    # attackers use in web requests in an effort to bypass detection. Text
    # transformations are used in rule match statements, to transform the
    # `FieldToMatch` request component before inspecting it, and they're
    # used in rate-based rule statements, to transform request components
    # before using them as custom aggregation keys. If you specify one or
    # more transformations to apply, WAF performs all transformations on the
    # specified content, starting from the lowest priority setting, and then
    # uses the transformed component contents.
    member text_transformations : ::Array(AWS::WAFV2::TextTransformation), "TextTransformations", required: true

    define_shape_methods
  end

  # Specifies the request's URI path as an aggregate key for a rate-based
  # rule. Each distinct URI path contributes to the aggregation instance. If
  # you use just the URI path as your custom key, then each URI path fully
  # defines an aggregation instance.
  class RateLimitUriPath
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Text transformations eliminate some of the unusual formatting that
    # attackers use in web requests in an effort to bypass detection. Text
    # transformations are used in rule match statements, to transform the
    # `FieldToMatch` request component before inspecting it, and they're
    # used in rate-based rule statements, to transform request components
    # before using them as custom aggregation keys. If you specify one or
    # more transformations to apply, WAF performs all transformations on the
    # specified content, starting from the lowest priority setting, and then
    # uses the transformed component contents.
    member text_transformations : ::Array(AWS::WAFV2::TextTransformation), "TextTransformations", required: true

    define_shape_methods
  end

  # A single regular expression. This is used in a RegexPatternSet and also
  # in the configuration for the Amazon Web Services Managed Rules rule
  # group `AWSManagedRulesAntiDDoSRuleSet`.
  class Regex
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The string representing the regular expression. WAF enforces a quota
    # on the maximum number of characters in a regex pattern. For the
    # current limit, see [WAF
    # quotas](https://docs.aws.amazon.com/waf/latest/developerguide/limits.html)
    # in the *WAF Developer Guide*.
    member regex_string : ::String, "RegexString"

    define_shape_methods
  end

  # A rule statement used to search web request components for a match
  # against a single regular expression.
  class RegexMatchStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The string representing the regular expression. WAF enforces a quota
    # on the maximum number of characters in a regex pattern. For the
    # current limit, see [WAF
    # quotas](https://docs.aws.amazon.com/waf/latest/developerguide/limits.html)
    # in the *WAF Developer Guide*.
    member regex_string : ::String, "RegexString", required: true

    # **Required.**
    # The part of the web request that you want WAF to inspect.
    member field_to_match : AWS::WAFV2::FieldToMatch, "FieldToMatch", required: true

    # **Required.**
    # Text transformations eliminate some of the unusual formatting that
    # attackers use in web requests in an effort to bypass detection. Text
    # transformations are used in rule match statements, to transform the
    # `FieldToMatch` request component before inspecting it, and they're
    # used in rate-based rule statements, to transform request components
    # before using them as custom aggregation keys. If you specify one or
    # more transformations to apply, WAF performs all transformations on the
    # specified content, starting from the lowest priority setting, and then
    # uses the transformed component contents.
    member text_transformations : ::Array(AWS::WAFV2::TextTransformation), "TextTransformations", required: true

    # Pre-parse text transformations normalize the raw query string before
    # WAF parses it into individual query arguments. They are applied before
    # the standard text transformations. Pre-parse text transformations are
    # only supported when `FieldToMatch` is `SingleQueryArgument` or
    # `AllQueryArguments`. You can specify up to 10 pre-parse text
    # transformations per rule statement.
    member pre_parse_text_transformations : ::Array(AWS::WAFV2::PreParseTextTransformation), "PreParseTextTransformations"

    define_shape_methods
  end

  # Contains one or more regular expressions.
  #
  # WAF assigns an ARN to each `RegexPatternSet` that you create. To use a
  # set in a rule, you provide the ARN to the Rule statement
  # RegexPatternSetReferenceStatement.
  class RegexPatternSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the set. You cannot change the name after you create the
    # set.
    member name : ::String, "Name"

    # A unique identifier for the set. This ID is returned in the responses
    # to create and list commands. You provide it to operations like update
    # and delete.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the entity.
    member arn : ::String, "ARN"

    # A description of the set that helps with identification.
    member description : ::String, "Description"

    # The regular expression patterns in the set.
    member regular_expression_list : ::Array(AWS::WAFV2::Regex), "RegularExpressionList"

    define_shape_methods
  end

  # A rule statement used to search web request components for matches with
  # regular expressions. To use this, create a RegexPatternSet that
  # specifies the expressions that you want to detect, then use the ARN of
  # that set in this statement. A web request matches the pattern set rule
  # statement if the request component matches any of the patterns in the
  # set. To create a regex pattern set, see CreateRegexPatternSet.
  #
  # Each regex pattern set rule statement references a regex pattern set.
  # You create and maintain the set independent of your rules. This allows
  # you to use the single set in multiple rules. When you update the
  # referenced set, WAF automatically updates all rules that reference it.
  class RegexPatternSetReferenceStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the RegexPatternSet that this
    # statement references.
    member arn : ::String, "ARN", required: true

    # **Required.**
    # The part of the web request that you want WAF to inspect.
    member field_to_match : AWS::WAFV2::FieldToMatch, "FieldToMatch", required: true

    # **Required.**
    # Text transformations eliminate some of the unusual formatting that
    # attackers use in web requests in an effort to bypass detection. Text
    # transformations are used in rule match statements, to transform the
    # `FieldToMatch` request component before inspecting it, and they're
    # used in rate-based rule statements, to transform request components
    # before using them as custom aggregation keys. If you specify one or
    # more transformations to apply, WAF performs all transformations on the
    # specified content, starting from the lowest priority setting, and then
    # uses the transformed component contents.
    member text_transformations : ::Array(AWS::WAFV2::TextTransformation), "TextTransformations", required: true

    # Pre-parse text transformations normalize the raw query string before
    # WAF parses it into individual query arguments. They are applied before
    # the standard text transformations. Pre-parse text transformations are
    # only supported when `FieldToMatch` is `SingleQueryArgument` or
    # `AllQueryArguments`. You can specify up to 10 pre-parse text
    # transformations per rule statement.
    member pre_parse_text_transformations : ::Array(AWS::WAFV2::PreParseTextTransformation), "PreParseTextTransformations"

    define_shape_methods
  end

  # High-level information about a RegexPatternSet, returned by operations
  # like create and list. This provides information like the ID, that you
  # can use to retrieve and manage a `RegexPatternSet`, and the ARN, that
  # you provide to the RegexPatternSetReferenceStatement to use the pattern
  # set in a Rule.
  class RegexPatternSetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the data type instance. You cannot change the name after
    # you create the instance.
    member name : ::String, "Name"

    # A unique identifier for the set. This ID is returned in the responses
    # to create and list commands. You provide it to operations like update
    # and delete.
    member id : ::String, "Id"

    # A description of the set that helps with identification.
    member description : ::String, "Description"

    # A token used for optimistic locking. WAF returns a token to your `get`
    # and `list` requests, to mark the state of the entity at the time of
    # the request. To make changes to the entity associated with the token,
    # you provide the token to operations like `update` and `delete`. WAF
    # uses the token to ensure that no changes have been made to the entity
    # since you last retrieved it. If a change has been made, the update
    # fails with a `WAFOptimisticLockException`. If this happens, perform
    # another `get`, and use the new token returned by that operation.
    member lock_token : ::String, "LockToken"

    # The Amazon Resource Name (ARN) of the entity.
    member arn : ::String, "ARN"

    define_shape_methods
  end

  # An API security event that an event actor is associated with.
  class RelatedEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the event. You provide this to GetEvent to
    # retrieve the details of the event.
    member event_id : ::String, "EventId"

    # The time when the event started.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The fully qualified name of the label that WAF assigned to the event.
    member label : ::String, "Label"

    # The API security threat category of the event. For example,
    # `API2:2023`.
    member category : ::String, "Category"

    # The confidence level of the event detection: `LOW`, `MEDIUM`, or
    # `HIGH`.
    member confidence : (AWS::WAFV2::Confidence | ::String), "Confidence", converter: AWS::WAFV2::Converters::Confidence

    # The API patterns that the event involves.
    member api_patterns : ::Array(AWS::WAFV2::ApiPattern), "ApiPatterns"

    define_shape_methods
  end

  # High level information for an SDK release.
  class ReleaseSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The release version.
    member release_version : ::String, "ReleaseVersion"

    # The timestamp of the release.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Customizes the maximum size of the request body that your protected
  # Application Load Balancer, CloudFront, API Gateway, Amazon Cognito, App
  # Runner, Verified Access, and Elastic Load Balancing for Envoy resources
  # forward to WAF for inspection. The default size is 8 KB (8,192 bytes)
  # for Application Load Balancer and 16 KB (16,384 bytes) for the other
  # resource types. You can change the setting for any of the available
  # resource types.
  #
  # **Note:**
  #
  # You are charged additional fees when your protected resources forward
  # body sizes that are larger than the default. For more information, see
  # [WAF Pricing](http://aws.amazon.com/waf/pricing/).
  #
  # Example JSON: `{ "API_GATEWAY": "KB_48", "APP_RUNNER_SERVICE": "KB_32",
  # "APPLICATION_LOAD_BALANCER": "KB_16" }`
  #
  # For AppSync, the limit is fixed at 8 KB (8,192 bytes).
  #
  # This is used in the `AssociationConfig` of the web ACL.
  class RequestBodyAssociatedResourceTypeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the maximum size of the web request body component that an
    # associated Application Load Balancer, CloudFront, API Gateway, Amazon
    # Cognito, App Runner, Verified Access, or Elastic Load Balancing for
    # Envoy resource should send to WAF for inspection. This applies to
    # statements in the web ACL that inspect the body or JSON body.
    #
    # You can specify `KB_8` only for Application Load Balancer, with the
    # `APPLICATION_LOAD_BALANCER` resource type.
    #
    # Default: `8 KB (8,192 bytes)` for Application Load Balancer and `16 KB
    # (16,384 bytes)` for the other resource types
    member default_size_inspection_limit : (AWS::WAFV2::SizeInspectionLimit | ::String), "DefaultSizeInspectionLimit", converter: AWS::WAFV2::Converters::SizeInspectionLimit, required: true

    define_shape_methods
  end

  # The criteria for inspecting login requests, used by the ATP rule group
  # to validate credentials usage.
  #
  # This is part of the `AWSManagedRulesATPRuleSet` configuration in
  # `ManagedRuleGroupConfig`.
  #
  # In these settings, you specify how your application accepts login
  # attempts by providing the request payload type and the names of the
  # fields within the request body where the username and password are
  # provided.
  class RequestInspection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The payload type for your login endpoint, either JSON or form encoded.
    member payload_type : (AWS::WAFV2::PayloadType | ::String), "PayloadType", converter: AWS::WAFV2::Converters::PayloadType, required: true

    # **Required.**
    # The name of the field in the request payload that contains your
    # customer's username.
    #
    # How you specify this depends on the request inspection payload type.
    #
    # - For JSON payloads, specify the field name in JSON pointer syntax.
    #   For information about the JSON Pointer syntax, see the Internet
    #   Engineering Task Force (IETF) documentation [JavaScript Object
    #   Notation (JSON) Pointer](https://tools.ietf.org/html/rfc6901). For
    #   example, for the JSON payload `{ "form": { "username":
    #   "THE_USERNAME" } }`, the username field specification is
    #   `/form/username`.
    # - For form encoded payload types, use the HTML form names. For
    #   example, for an HTML form with the input element named `username1`,
    #   the username field specification is `username1`
    member username_field : AWS::WAFV2::UsernameField, "UsernameField", required: true

    # **Required.**
    # The name of the field in the request payload that contains your
    # customer's password.
    #
    # How you specify this depends on the request inspection payload type.
    #
    # - For JSON payloads, specify the field name in JSON pointer syntax.
    #   For information about the JSON Pointer syntax, see the Internet
    #   Engineering Task Force (IETF) documentation [JavaScript Object
    #   Notation (JSON) Pointer](https://tools.ietf.org/html/rfc6901). For
    #   example, for the JSON payload `{ "form": { "password":
    #   "THE_PASSWORD" } }`, the password field specification is
    #   `/form/password`.
    # - For form encoded payload types, use the HTML form names. For
    #   example, for an HTML form with the input element named `password1`,
    #   the password field specification is `password1`.
    member password_field : AWS::WAFV2::PasswordField, "PasswordField", required: true

    define_shape_methods
  end

  # The criteria for inspecting account creation requests, used by the ACFP
  # rule group to validate and track account creation attempts.
  #
  # This is part of the `AWSManagedRulesACFPRuleSet` configuration in
  # `ManagedRuleGroupConfig`.
  #
  # In these settings, you specify how your application accepts account
  # creation attempts by providing the request payload type and the names of
  # the fields within the request body where the username, password, email,
  # and primary address and phone number fields are provided.
  class RequestInspectionACFP
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The payload type for your account creation endpoint, either JSON or
    # form encoded.
    member payload_type : (AWS::WAFV2::PayloadType | ::String), "PayloadType", converter: AWS::WAFV2::Converters::PayloadType, required: true

    # The name of the field in the request payload that contains your
    # customer's username.
    #
    # How you specify this depends on the request inspection payload type.
    #
    # - For JSON payloads, specify the field name in JSON pointer syntax.
    #   For information about the JSON Pointer syntax, see the Internet
    #   Engineering Task Force (IETF) documentation [JavaScript Object
    #   Notation (JSON) Pointer](https://tools.ietf.org/html/rfc6901). For
    #   example, for the JSON payload `{ "form": { "username":
    #   "THE_USERNAME" } }`, the username field specification is
    #   `/form/username`.
    # - For form encoded payload types, use the HTML form names. For
    #   example, for an HTML form with the input element named `username1`,
    #   the username field specification is `username1`
    member username_field : AWS::WAFV2::UsernameField, "UsernameField"

    # The name of the field in the request payload that contains your
    # customer's password.
    #
    # How you specify this depends on the request inspection payload type.
    #
    # - For JSON payloads, specify the field name in JSON pointer syntax.
    #   For information about the JSON Pointer syntax, see the Internet
    #   Engineering Task Force (IETF) documentation [JavaScript Object
    #   Notation (JSON) Pointer](https://tools.ietf.org/html/rfc6901). For
    #   example, for the JSON payload `{ "form": { "password":
    #   "THE_PASSWORD" } }`, the password field specification is
    #   `/form/password`.
    # - For form encoded payload types, use the HTML form names. For
    #   example, for an HTML form with the input element named `password1`,
    #   the password field specification is `password1`.
    member password_field : AWS::WAFV2::PasswordField, "PasswordField"

    # The name of the field in the request payload that contains your
    # customer's email.
    #
    # How you specify this depends on the request inspection payload type.
    #
    # - For JSON payloads, specify the field name in JSON pointer syntax.
    #   For information about the JSON Pointer syntax, see the Internet
    #   Engineering Task Force (IETF) documentation [JavaScript Object
    #   Notation (JSON) Pointer](https://tools.ietf.org/html/rfc6901). For
    #   example, for the JSON payload `{ "form": { "email": "THE_EMAIL" }
    #   }`, the email field specification is `/form/email`.
    # - For form encoded payload types, use the HTML form names. For
    #   example, for an HTML form with the input element named `email1`, the
    #   email field specification is `email1`.
    member email_field : AWS::WAFV2::EmailField, "EmailField"

    # The names of the fields in the request payload that contain your
    # customer's primary phone number.
    #
    # Order the phone number fields in the array exactly as they are ordered
    # in the request payload.
    #
    # How you specify the phone number fields depends on the request
    # inspection payload type.
    #
    # - For JSON payloads, specify the field identifiers in JSON pointer
    #   syntax. For information about the JSON Pointer syntax, see the
    #   Internet Engineering Task Force (IETF) documentation [JavaScript
    #   Object Notation (JSON)
    #   Pointer](https://tools.ietf.org/html/rfc6901). For example, for the
    #   JSON payload `{ "form": { "primaryphoneline1": "THE_PHONE1",
    #   "primaryphoneline2": "THE_PHONE2", "primaryphoneline3": "THE_PHONE3"
    #   } }`, the phone number field identifiers are
    #   `/form/primaryphoneline1`, `/form/primaryphoneline2`, and
    #   `/form/primaryphoneline3`.
    # - For form encoded payload types, use the HTML form names. For
    #   example, for an HTML form with input elements named
    #   `primaryphoneline1`, `primaryphoneline2`, and `primaryphoneline3`,
    #   the phone number field identifiers are `primaryphoneline1`,
    #   `primaryphoneline2`, and `primaryphoneline3`.
    member phone_number_fields : ::Array(AWS::WAFV2::PhoneNumberField), "PhoneNumberFields"

    # The names of the fields in the request payload that contain your
    # customer's primary physical address.
    #
    # Order the address fields in the array exactly as they are ordered in
    # the request payload.
    #
    # How you specify the address fields depends on the request inspection
    # payload type.
    #
    # - For JSON payloads, specify the field identifiers in JSON pointer
    #   syntax. For information about the JSON Pointer syntax, see the
    #   Internet Engineering Task Force (IETF) documentation [JavaScript
    #   Object Notation (JSON)
    #   Pointer](https://tools.ietf.org/html/rfc6901). For example, for the
    #   JSON payload `{ "form": { "primaryaddressline1": "THE_ADDRESS1",
    #   "primaryaddressline2": "THE_ADDRESS2", "primaryaddressline3":
    #   "THE_ADDRESS3" } }`, the address field idenfiers are
    #   `/form/primaryaddressline1`, `/form/primaryaddressline2`, and
    #   `/form/primaryaddressline3`.
    # - For form encoded payload types, use the HTML form names. For
    #   example, for an HTML form with input elements named
    #   `primaryaddressline1`, `primaryaddressline2`, and
    #   `primaryaddressline3`, the address fields identifiers are
    #   `primaryaddressline1`, `primaryaddressline2`, and
    #   `primaryaddressline3`.
    member address_fields : ::Array(AWS::WAFV2::AddressField), "AddressFields"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::ResourceType, ResourceType,
    {ApplicationLoadBalancer, "APPLICATION_LOAD_BALANCER", ""},
    {ApiGateway, "API_GATEWAY", ""},
    {Appsync, "APPSYNC", ""},
    {CognitioUserPool, "COGNITO_USER_POOL", ""},
    {AppRunnerService, "APP_RUNNER_SERVICE", ""},
    {VerifiedAccessInstance, "VERIFIED_ACCESS_INSTANCE", ""},
    {Amplify, "AMPLIFY", ""},
    {AmplifyGen3, "AMPLIFY_GEN_3", ""},
    {ElbProxy, "ELB_PROXY", ""},
    {AgentcoreGateway, "AGENTCORE_GATEWAY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::ResponseContentType, ResponseContentType,
    {TextPlain, "TEXT_PLAIN", ""},
    {TextHtml, "TEXT_HTML", ""},
    {ApplicationJson, "APPLICATION_JSON", ""},
  )

  # The criteria for inspecting responses to login requests and account
  # creation requests, used by the ATP and ACFP rule groups to track login
  # and account creation success and failure rates.
  #
  # **Note:**
  #
  # Response inspection is available only in web ACLs that protect Amazon
  # CloudFront distributions.
  #
  # The rule groups evaluates the responses that your protected resources
  # send back to client login and account creation attempts, keeping count
  # of successful and failed attempts from each IP address and client
  # session. Using this information, the rule group labels and mitigates
  # requests from client sessions and IP addresses with too much suspicious
  # activity in a short amount of time.
  #
  # This is part of the `AWSManagedRulesATPRuleSet` and
  # `AWSManagedRulesACFPRuleSet` configurations in `ManagedRuleGroupConfig`.
  #
  # Enable response inspection by configuring exactly one component of the
  # response to inspect, for example, `Header` or `StatusCode`. You can't
  # configure more than one component for inspection. If you don't configure
  # any of the response inspection options, response inspection is disabled.
  class ResponseInspection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Configures inspection of the response status code for success and
    # failure indicators.
    member status_code : AWS::WAFV2::ResponseInspectionStatusCode, "StatusCode"

    # Configures inspection of the response header for success and failure
    # indicators.
    member header : AWS::WAFV2::ResponseInspectionHeader, "Header"

    # Configures inspection of the response body for success and failure
    # indicators. WAF can inspect the first 65,536 bytes (64 KB) of the
    # response body.
    member body_contains : AWS::WAFV2::ResponseInspectionBodyContains, "BodyContains"

    # Configures inspection of the response JSON for success and failure
    # indicators. WAF can inspect the first 65,536 bytes (64 KB) of the
    # response JSON.
    member json : AWS::WAFV2::ResponseInspectionJson, "Json"

    define_shape_methods
  end

  # Configures inspection of the response body. WAF can inspect the first
  # 65,536 bytes (64 KB) of the response body. This is part of the
  # `ResponseInspection` configuration for `AWSManagedRulesATPRuleSet` and
  # `AWSManagedRulesACFPRuleSet`.
  #
  # **Note:**
  #
  # Response inspection is available only in web ACLs that protect Amazon
  # CloudFront distributions.
  class ResponseInspectionBodyContains
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Strings in the body of the response that indicate a successful login
    # or account creation attempt. To be counted as a success, the string
    # can be anywhere in the body and must be an exact match, including
    # case. Each string must be unique among the success and failure
    # strings.
    #
    # JSON examples: `"SuccessStrings": [ "Login successful" ]` and
    # `"SuccessStrings": [ "Account creation successful", "Welcome to our
    # site!" ]`
    member success_strings : ::Array(::String), "SuccessStrings", required: true

    # **Required.**
    # Strings in the body of the response that indicate a failed login or
    # account creation attempt. To be counted as a failure, the string can
    # be anywhere in the body and must be an exact match, including case.
    # Each string must be unique among the success and failure strings.
    #
    # JSON example: `"FailureStrings": [ "Request failed" ]`
    member failure_strings : ::Array(::String), "FailureStrings", required: true

    define_shape_methods
  end

  # Configures inspection of the response header. This is part of the
  # `ResponseInspection` configuration for `AWSManagedRulesATPRuleSet` and
  # `AWSManagedRulesACFPRuleSet`.
  #
  # **Note:**
  #
  # Response inspection is available only in web ACLs that protect Amazon
  # CloudFront distributions.
  class ResponseInspectionHeader
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the header to match against. The name must be an exact
    # match, including case.
    #
    # JSON example: `"Name": [ "RequestResult" ]`
    member name : ::String, "Name", required: true

    # **Required.**
    # Values in the response header with the specified name that indicate a
    # successful login or account creation attempt. To be counted as a
    # success, the value must be an exact match, including case. Each value
    # must be unique among the success and failure values.
    #
    # JSON examples: `"SuccessValues": [ "LoginPassed", "Successful login"
    # ]` and `"SuccessValues": [ "AccountCreated", "Successful account
    # creation" ]`
    member success_values : ::Array(::String), "SuccessValues", required: true

    # **Required.**
    # Values in the response header with the specified name that indicate a
    # failed login or account creation attempt. To be counted as a failure,
    # the value must be an exact match, including case. Each value must be
    # unique among the success and failure values.
    #
    # JSON examples: `"FailureValues": [ "LoginFailed", "Failed login" ]`
    # and `"FailureValues": [ "AccountCreationFailed" ]`
    member failure_values : ::Array(::String), "FailureValues", required: true

    define_shape_methods
  end

  # Configures inspection of the response JSON. WAF can inspect the first
  # 65,536 bytes (64 KB) of the response JSON. This is part of the
  # `ResponseInspection` configuration for `AWSManagedRulesATPRuleSet` and
  # `AWSManagedRulesACFPRuleSet`.
  #
  # **Note:**
  #
  # Response inspection is available only in web ACLs that protect Amazon
  # CloudFront distributions.
  class ResponseInspectionJson
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the value to match against in the JSON. The
    # identifier must be an exact match, including case.
    #
    # JSON examples: `"Identifier": [ "/login/success" ]` and `"Identifier":
    # [ "/sign-up/success" ]`
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # Values for the specified identifier in the response JSON that indicate
    # a successful login or account creation attempt. To be counted as a
    # success, the value must be an exact match, including case. Each value
    # must be unique among the success and failure values.
    #
    # JSON example: `"SuccessValues": [ "True", "Succeeded" ]`
    member success_values : ::Array(::String), "SuccessValues", required: true

    # **Required.**
    # Values for the specified identifier in the response JSON that indicate
    # a failed login or account creation attempt. To be counted as a
    # failure, the value must be an exact match, including case. Each value
    # must be unique among the success and failure values.
    #
    # JSON example: `"FailureValues": [ "False", "Failed" ]`
    member failure_values : ::Array(::String), "FailureValues", required: true

    define_shape_methods
  end

  # Configures inspection of the response status code. This is part of the
  # `ResponseInspection` configuration for `AWSManagedRulesATPRuleSet` and
  # `AWSManagedRulesACFPRuleSet`.
  #
  # **Note:**
  #
  # Response inspection is available only in web ACLs that protect Amazon
  # CloudFront distributions.
  class ResponseInspectionStatusCode
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Status codes in the response that indicate a successful login or
    # account creation attempt. To be counted as a success, the response
    # status code must match one of these. Each code must be unique among
    # the success and failure status codes.
    #
    # JSON example: `"SuccessCodes": [ 200, 201 ]`
    member success_codes : ::Array(::Int32), "SuccessCodes", required: true

    # **Required.**
    # Status codes in the response that indicate a failed login or account
    # creation attempt. To be counted as a failure, the response status code
    # must match one of these. Each code must be unique among the success
    # and failure status codes.
    #
    # JSON example: `"FailureCodes": [ 400, 404 ]`
    member failure_codes : ::Array(::Int32), "FailureCodes", required: true

    define_shape_methods
  end

  # A summary of AI bot monetization revenue, including total revenue,
  # revenue by verification tier, and request counts.
  class RevenueBreakdown
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total revenue amount in the specified currency.
    member total_amount : ::String, "TotalAmount"

    # The revenue amount from verified AI bots.
    member verified_amount : ::String, "VerifiedAmount"

    # The revenue amount from unverified AI bots.
    member unverified_amount : ::String, "UnverifiedAmount"

    # The currency of the revenue amounts.
    member currency : (AWS::WAFV2::Currency | ::String), "Currency", converter: AWS::WAFV2::Converters::Currency

    # The total number of successfully settled payment transactions.
    member total_settled : ::Int64, "TotalSettled", default: 0_i64

    # The total number of HTTP 402 Payment Required responses served to AI
    # agents.
    member total_monetize_served : ::Int64, "TotalMonetizeServed", default: 0_i64

    define_shape_methods
  end

  # Revenue statistics for a single content path, including the path,
  # revenue amount, and request count.
  class RevenuePathStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URI path.
    member path : ::String, "Path", required: true

    # **Required.**
    # The percentage of total revenue from this path.
    member percentage : ::Float64, "Percentage", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The total revenue amount from this path in the specified currency.
    member amount : ::String, "Amount", required: true

    # **Required.**
    # The number of monetized requests to this path.
    member request_count : ::Int64, "RequestCount", default: 0_i64, required: true

    define_shape_methods
  end

  # A single rule, which you can use in a WebACL or RuleGroup to identify
  # web requests that you want to manage in some way. Each rule includes one
  # top-level Statement that WAF uses to identify matching web requests, and
  # parameters that govern how WAF handles them.
  class Rule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the rule.
    #
    # If you change the name of a `Rule` after you create it and you want
    # the rule's metric name to reflect the change, update the metric name
    # in the rule's `VisibilityConfig` settings. WAF doesn't automatically
    # update the metric name when you update the rule name.
    member name : ::String, "Name", required: true

    # **Required.**
    # If you define more than one `Rule` in a `WebACL`, WAF evaluates each
    # request against the `Rules` in order based on the value of `Priority`.
    # WAF processes rules with lower priority first. The priorities don't
    # need to be consecutive, but they must all be different.
    member priority : ::Int32, "Priority", default: 0, required: true

    # **Required.**
    # The WAF processing statement for the rule, for example
    # ByteMatchStatement or SizeConstraintStatement.
    member statement : AWS::WAFV2::Statement, "Statement", required: true

    # **Required.**
    # Defines and enables Amazon CloudWatch metrics and web request sample
    # collection.
    #
    # If you change the name of a `Rule` after you create it and you want
    # the rule's metric name to reflect the change, update the metric name
    # as well. WAF doesn't automatically update the metric name.
    member visibility_config : AWS::WAFV2::VisibilityConfig, "VisibilityConfig", required: true

    # The action that WAF should take on a web request when it matches the
    # rule statement. Settings at the web ACL level can override the rule
    # action setting.
    #
    # This is used only for rules whose statements do not reference a rule
    # group. Rule statements that reference a rule group include
    # `RuleGroupReferenceStatement` and `ManagedRuleGroupStatement`.
    #
    # You must specify either this `Action` setting or the rule
    # `OverrideAction` setting, but not both:
    #
    # - If the rule statement does not reference a rule group, use this rule
    #   action setting and not the rule override action setting.
    # - If the rule statement references a rule group, use the override
    #   action setting and not this action setting.
    member action : AWS::WAFV2::RuleAction, "Action"

    # The action to use in the place of the action that results from the
    # rule group evaluation. Set the override action to none to leave the
    # result of the rule group alone. Set it to count to override the result
    # to count only.
    #
    # You can only use this for rule statements that reference a rule group,
    # like `RuleGroupReferenceStatement` and `ManagedRuleGroupStatement`.
    #
    # **Note:**
    #
    # This option is usually set to none. It does not affect how the rules
    # in the rule group are evaluated. If you want the rules in the rule
    # group to only count matches, do not use this and instead use the rule
    # action override option, with `Count` action, in your rule group
    # reference statement settings.
    member override_action : AWS::WAFV2::OverrideAction, "OverrideAction"

    # Labels to apply to web requests that match the rule match statement.
    # WAF applies fully qualified labels to matching web requests. A fully
    # qualified label is the concatenation of a label namespace and a rule
    # label. The rule's rule group or web ACL defines the label namespace.
    #
    # **Note:**
    #
    # Any rule that isn't a rule group reference statement or managed rule
    # group statement can add labels to matching web requests.
    #
    # Rules that run after this rule in the web ACL can match against these
    # labels using a `LabelMatchStatement`.
    #
    # For each label, provide a case-sensitive string containing optional
    # namespaces and a label name, according to the following guidelines:
    #
    # - Separate each component of the label with a colon.
    # - Each namespace or name can have up to 128 characters.
    # - You can specify up to 5 namespaces in a label.
    # - Don't use the following reserved words in your label specification:
    #   `aws`, `waf`, `managed`, `rulegroup`, `webacl`, `regexpatternset`,
    #   or `ipset`.
    #
    # For example, `myLabelName` or `nameSpace1:nameSpace2:myLabelName`.
    member rule_labels : ::Array(AWS::WAFV2::Label), "RuleLabels"

    # Specifies how WAF should handle `CAPTCHA` evaluations. If you don't
    # specify this, WAF uses the `CAPTCHA` configuration that's defined for
    # the web ACL.
    member captcha_config : AWS::WAFV2::CaptchaConfig, "CaptchaConfig"

    # Specifies how WAF should handle `Challenge` evaluations. If you don't
    # specify this, WAF uses the challenge configuration that's defined for
    # the web ACL.
    member challenge_config : AWS::WAFV2::ChallengeConfig, "ChallengeConfig"

    define_shape_methods
  end

  # The action that WAF should take on a web request when it matches a
  # rule's statement. Settings at the web ACL level can override the rule
  # action setting.
  class RuleAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Instructs WAF to block the web request.
    member block : AWS::WAFV2::BlockAction, "Block"

    # Instructs WAF to allow the web request.
    member allow : AWS::WAFV2::AllowAction, "Allow"

    # Instructs WAF to count the web request and then continue evaluating
    # the request using the remaining rules in the web ACL.
    member count : AWS::WAFV2::CountAction, "Count"

    # Instructs WAF to run a `CAPTCHA` check against the web request.
    member captcha : AWS::WAFV2::CaptchaAction, "Captcha"

    # Instructs WAF to run a `Challenge` check against the web request.
    member challenge : AWS::WAFV2::ChallengeAction, "Challenge"

    # Instructs WAF to return an HTTP 402 Payment Required response with a
    # price manifest. The requesting client can complete payment and
    # resubmit the request to gain access. This is a terminating
    # action-requests that do not complete payment are blocked. This action
    # is available only for web ACLs associated with Amazon CloudFront
    # distributions and requires a `MonetizationConfig` on the web ACL.
    member monetize : AWS::WAFV2::MonetizeAction, "Monetize"

    define_shape_methods
  end

  # Action setting to use in the place of a rule action that is configured
  # inside the rule group. You specify one override for each rule whose
  # action you want to change.
  #
  # **Note:**
  #
  # Verify the rule names in your overrides carefully. With managed rule
  # groups, WAF silently ignores any override that uses an invalid rule
  # name. With customer-owned rule groups, invalid rule names in your
  # overrides will cause web ACL updates to fail. An invalid rule name is
  # any name that doesn't exactly match the case-sensitive name of an
  # existing rule in the rule group.
  #
  # You can use overrides for testing, for example you can override all of
  # rule actions to `Count` and then monitor the resulting count metrics to
  # understand how the rule group would handle your web traffic. You can
  # also permanently override some or all actions, to modify how the rule
  # group manages your web traffic.
  class RuleActionOverride
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the rule to override.
    #
    # **Note:**
    #
    # Verify the rule names in your overrides carefully. With managed rule
    # groups, WAF silently ignores any override that uses an invalid rule
    # name. With customer-owned rule groups, invalid rule names in your
    # overrides will cause web ACL updates to fail. An invalid rule name is
    # any name that doesn't exactly match the case-sensitive name of an
    # existing rule in the rule group.
    member name : ::String, "Name", required: true

    # **Required.**
    # The override action to use, in place of the configured action of the
    # rule in the rule group.
    member action_to_use : AWS::WAFV2::RuleAction, "ActionToUse", required: true

    define_shape_methods
  end

  # A rule group defines a collection of rules to inspect and control web
  # requests that you can use in a WebACL. When you create a rule group, you
  # define an immutable capacity limit. If you update a rule group, you must
  # stay within the capacity. This allows others to reuse the rule group
  # with confidence in its capacity requirements.
  class RuleGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the rule group. You cannot change the name of a rule group
    # after you create it.
    member name : ::String, "Name", required: true

    # **Required.**
    # A unique identifier for the rule group. This ID is returned in the
    # responses to create and list commands. You provide it to operations
    # like update and delete.
    member id : ::String, "Id", required: true

    # **Required.**
    # The web ACL capacity units (WCUs) required for this rule group.
    #
    # When you create your own rule group, you define this, and you cannot
    # change it after creation. When you add or modify the rules in a rule
    # group, WAF enforces this limit. You can check the capacity for a set
    # of rules using CheckCapacity.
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
    member capacity : ::Int64, "Capacity", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the entity.
    member arn : ::String, "ARN", required: true

    # **Required.**
    # Defines and enables Amazon CloudWatch metrics and web request sample
    # collection.
    member visibility_config : AWS::WAFV2::VisibilityConfig, "VisibilityConfig", required: true

    # A description of the rule group that helps with identification.
    member description : ::String, "Description"

    # The Rule statements used to identify the web requests that you want to
    # manage. Each rule includes one top-level statement that WAF uses to
    # identify matching web requests, and parameters that govern how WAF
    # handles them.
    member rules : ::Array(AWS::WAFV2::Rule), "Rules"

    # The label namespace prefix for this rule group. All labels added by
    # rules in this rule group have this prefix.
    #
    # - The syntax for the label namespace prefix for your rule groups is
    #   the following: `awswaf::rulegroup::`
    # - When a rule with a label matches a web request, WAF adds the fully
    #   qualified label to the request. A fully qualified label is made up
    #   of the label namespace from the rule group or web ACL where the rule
    #   is defined and the label from the rule, separated by a colon: `:`
    member label_namespace : ::String, "LabelNamespace"

    # A map of custom response keys and content bodies. When you create a
    # rule with a block action, you can send a custom response to the web
    # request. You define these for the rule group, and then use them in the
    # rules that you define in the rule group.
    #
    # For information about customizing web requests and responses, see
    # [Customizing web requests and responses in
    # WAF](https://docs.aws.amazon.com/waf/latest/developerguide/waf-custom-request-response.html)
    # in the *WAF Developer Guide*.
    #
    # For information about the limits on count and size for custom request
    # and response settings, see [WAF
    # quotas](https://docs.aws.amazon.com/waf/latest/developerguide/limits.html)
    # in the *WAF Developer Guide*.
    member custom_response_bodies : ::Hash(::String, AWS::WAFV2::CustomResponseBody), "CustomResponseBodies"

    # The labels that one or more rules in this rule group add to matching
    # web requests. These labels are defined in the `RuleLabels` for a Rule.
    member available_labels : ::Array(AWS::WAFV2::LabelSummary), "AvailableLabels"

    # The labels that one or more rules in this rule group match against in
    # label match statements. These labels are defined in a
    # `LabelMatchStatement` specification, in the Statement definition of a
    # rule.
    member consumed_labels : ::Array(AWS::WAFV2::LabelSummary), "ConsumedLabels"

    # The monetization configuration for the rule group. Required when any
    # rule in the rule group uses the `Monetize` action. When a rule group
    # with a `MonetizationConfig` is used in a web ACL, the rule group's
    # configuration applies to rules within that group unless overridden at
    # the web ACL level.
    member monetization_config : AWS::WAFV2::MonetizationConfig, "MonetizationConfig"

    define_shape_methods
  end

  # A rule statement used to run the rules that are defined in a RuleGroup.
  # To use this, create a rule group with your rules, then provide the ARN
  # of the rule group in this statement.
  #
  # You cannot nest a `RuleGroupReferenceStatement`, for example for use
  # inside a `NotStatement` or `OrStatement`. You cannot use a rule group
  # reference statement inside another rule group. You can only reference a
  # rule group as a top-level statement within a rule that you define in a
  # web ACL.
  class RuleGroupReferenceStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the entity.
    member arn : ::String, "ARN", required: true

    # Rules in the referenced rule group whose actions are set to `Count`.
    #
    # **Note:**
    #
    # Instead of this option, use `RuleActionOverrides`. It accepts any
    # valid action setting, including `Count`.
    member excluded_rules : ::Array(AWS::WAFV2::ExcludedRule), "ExcludedRules"

    # Action settings to use in the place of the rule actions that are
    # configured inside the rule group. You specify one override for each
    # rule whose action you want to change.
    #
    # **Note:**
    #
    # Verify the rule names in your overrides carefully. With managed rule
    # groups, WAF silently ignores any override that uses an invalid rule
    # name. With customer-owned rule groups, invalid rule names in your
    # overrides will cause web ACL updates to fail. An invalid rule name is
    # any name that doesn't exactly match the case-sensitive name of an
    # existing rule in the rule group.
    #
    # You can use overrides for testing, for example you can override all of
    # rule actions to `Count` and then monitor the resulting count metrics
    # to understand how the rule group would handle your web traffic. You
    # can also permanently override some or all actions, to modify how the
    # rule group manages your web traffic.
    member rule_action_overrides : ::Array(AWS::WAFV2::RuleActionOverride), "RuleActionOverrides"

    define_shape_methods
  end

  # High-level information about a RuleGroup, returned by operations like
  # create and list. This provides information like the ID, that you can use
  # to retrieve and manage a `RuleGroup`, and the ARN, that you provide to
  # the RuleGroupReferenceStatement to use the rule group in a Rule.
  class RuleGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the data type instance. You cannot change the name after
    # you create the instance.
    member name : ::String, "Name"

    # A unique identifier for the rule group. This ID is returned in the
    # responses to create and list commands. You provide it to operations
    # like update and delete.
    member id : ::String, "Id"

    # A description of the rule group that helps with identification.
    member description : ::String, "Description"

    # A token used for optimistic locking. WAF returns a token to your `get`
    # and `list` requests, to mark the state of the entity at the time of
    # the request. To make changes to the entity associated with the token,
    # you provide the token to operations like `update` and `delete`. WAF
    # uses the token to ensure that no changes have been made to the entity
    # since you last retrieved it. If a change has been made, the update
    # fails with a `WAFOptimisticLockException`. If this happens, perform
    # another `get`, and use the new token returned by that operation.
    member lock_token : ::String, "LockToken"

    # The Amazon Resource Name (ARN) of the entity.
    member arn : ::String, "ARN"

    define_shape_methods
  end

  # High-level information about a Rule, returned by operations like
  # DescribeManagedRuleGroup. This provides information like the ID, that
  # you can use to retrieve and manage a `RuleGroup`, and the ARN, that you
  # provide to the RuleGroupReferenceStatement to use the rule group in a
  # Rule.
  class RuleSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the rule.
    member name : ::String, "Name"

    # The action that WAF should take on a web request when it matches a
    # rule's statement. Settings at the web ACL level can override the rule
    # action setting.
    member action : AWS::WAFV2::RuleAction, "Action"

    define_shape_methods
  end

  # Represents a single sampled web request. The response from
  # GetSampledRequests includes a `SampledHTTPRequests` complex type that
  # appears as `SampledRequests` in the response syntax.
  # `SampledHTTPRequests` contains an array of `SampledHTTPRequest` objects.
  class SampledHTTPRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A complex type that contains detailed information about the request.
    member request : AWS::WAFV2::HTTPRequest, "Request", required: true

    # **Required.**
    # A value that indicates how one result in the response relates
    # proportionally to other results in the response. For example, a result
    # that has a weight of `2` represents roughly twice as many web requests
    # as a result that has a weight of `1`.
    member weight : ::Int64, "Weight", default: 0_i64, required: true

    # The time at which WAF received the request from your Amazon Web
    # Services resource, in Unix time format (in seconds).
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    # The action that WAF applied to the request.
    member action : ::String, "Action"

    # The name of the `Rule` that the request matched. For managed rule
    # groups, the format for this name is `##`. For your own rule groups,
    # the format for this name is `#`. If the rule is not in a rule group,
    # this field is absent.
    member rule_name_within_rule_group : ::String, "RuleNameWithinRuleGroup"

    # Custom request headers inserted by WAF into the request, according to
    # the custom request configuration for the matching rule action.
    member request_headers_inserted : ::Array(AWS::WAFV2::HTTPHeader), "RequestHeadersInserted"

    # The response code that was sent for the request.
    member response_code_sent : ::Int32, "ResponseCodeSent"

    # Labels applied to the web request by matching rules. WAF applies fully
    # qualified labels to matching web requests. A fully qualified label is
    # the concatenation of a label namespace and a rule label. The rule's
    # rule group or web ACL defines the label namespace.
    #
    # For example,
    # `awswaf:111122223333:myRuleGroup:testRules:testNS1:testNS2:labelNameA`
    # or `awswaf:managed:aws:managed-rule-set:header:encoding:utf8`.
    member labels : ::Array(AWS::WAFV2::Label), "Labels"

    # The `CAPTCHA` response for the request.
    member captcha_response : AWS::WAFV2::CaptchaResponse, "CaptchaResponse"

    # The `Challenge` response for the request.
    member challenge_response : AWS::WAFV2::ChallengeResponse, "ChallengeResponse"

    # Used only for rule group rules that have a rule action override in
    # place in the web ACL. This is the action that the rule group rule is
    # configured for, and not the action that was applied to the request.
    # The action that WAF applied is the `Action` value.
    member overridden_action : ::String, "OverriddenAction"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::Scope, Scope,
    {Cloudfront, "CLOUDFRONT", ""},
    {Regional, "REGIONAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::SensitivityLevel, SensitivityLevel,
    {Low, "LOW", ""},
    {High, "HIGH", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::SensitivityToAct, SensitivityToAct,
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
  )

  # A single settlement transaction record for AI bot monetization. Contains
  # details about the payment including timestamp, amount, status, and the
  # parties involved.
  class SettlementRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The timestamp when the settlement was recorded.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the settlement. Possible values:
    #
    # - `SETTLED` - The payment was successfully settled on the blockchain
    #   and the transfer from the payer's wallet to the publisher's wallet
    #   is confirmed. The `TransactionId` field contains the on-chain
    #   transaction hash. Content is served to the client.
    # - `PENDING` - The blockchain transaction has been submitted but not
    #   yet confirmed on-chain. This is a transient state that automatically
    #   resolves to either `SETTLED` or `FAILED`. No action is required.
    #   While pending, content is not served and the API returns a 402
    #   response. Clients can retry the request.
    # - `FAILED` - The payment settlement was attempted but failed. Possible
    #   causes include insufficient funds, an expired payment authorization,
    #   or a reverted blockchain transaction. The `failureReason` field
    #   contains a machine-readable error code. Content is not served.
    # - `SERVICE_ERROR` - Settlement could not be completed due to an
    #   internal service issue or an issue with the payment network. Content
    #   is not served. The client's payment authorization remains valid and
    #   the request can be retried.
    # - `SKIPPED_ORIGIN_ERROR` - The origin returned a non-2xx response, so
    #   settlement was intentionally skipped. The client is not charged.
    # - `DUPLICATE` - A prior request with the same payment payload has
    #   already been settled. This status typically appears when a previous
    #   attempt timed out but the payment was ultimately processed. The
    #   client is not charged again.
    member status : (AWS::WAFV2::SettlementStatus | ::String), "Status", converter: AWS::WAFV2::Converters::SettlementStatus, required: true

    # **Required.**
    # The payment amount in the specified currency.
    member amount : ::String, "Amount", required: true

    # The blockchain wallet address of the paying AI agent.
    member payer_address : ::String, "PayerAddress"

    # Your receiving wallet address.
    member wallet_address : ::String, "WalletAddress"

    # The currency of the payment amount.
    member currency : (AWS::WAFV2::Currency | ::String), "Currency", converter: AWS::WAFV2::Converters::Currency

    # The blockchain network on which the settlement occurred.
    member network : ::String, "Network"

    # The blockchain transaction identifier. You can use this to verify the
    # transaction on a blockchain explorer.
    member transaction_id : ::String, "TransactionId"

    # The WAF request ID associated with this settlement.
    member request_id : ::String, "RequestId"

    # The name of the AI bot that made the payment.
    member source_name : ::String, "SourceName"

    # The organization associated with the AI bot.
    member organization : ::String, "Organization"

    # The category of the AI bot source.
    member source_category : ::String, "SourceCategory"

    # The declared intent of the AI bot request.
    member intent : ::String, "Intent"

    # Whether the AI bot's identity was verified.
    member verified : ::Bool, "Verified", default: false

    # The content path that was accessed.
    member content_path : ::String, "ContentPath"

    # The ARN of the web ACL that processed the request.
    member web_acl_arn : ::String, "WebAclArn"

    # The timestamp of the original web request.
    member request_timestamp : ::Time, "RequestTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::SettlementSortBy, SettlementSortBy,
    {Timestamp, "TIMESTAMP", ""},
    {Amount, "AMOUNT", ""},
    {Name, "NAME", ""},
    {Status, "STATUS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::SettlementStatus, SettlementStatus,
    {Settled, "SETTLED", ""},
    {Pending, "PENDING", ""},
    {Failed, "FAILED", ""},
    {ServiceError, "SERVICE_ERROR", ""},
    {SkippedOriginError, "SKIPPED_ORIGIN_ERROR", ""},
    {Duplicate, "DUPLICATE", ""},
  )

  # Inspect one of the headers in the web request, identified by name, for
  # example, `User-Agent` or `Referer`. The name isn't case sensitive.
  #
  # You can filter and inspect all headers with the `FieldToMatch` setting
  # `Headers`.
  #
  # This is used to indicate the web request component to inspect, in the
  # FieldToMatch specification.
  #
  # Example JSON: `"SingleHeader": { "Name": "haystack" }`
  class SingleHeader
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the query header to inspect.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # Inspect one query argument in the web request, identified by name, for
  # example *UserName* or *SalesRegion*. The name isn't case sensitive.
  #
  # This is used to indicate the web request component to inspect, in the
  # FieldToMatch specification.
  #
  # Example JSON: `"SingleQueryArgument": { "Name": "myArgument" }`
  class SingleQueryArgument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the query argument to inspect.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # A rule statement that compares a number of bytes against the size of a
  # request component, using a comparison operator, such as greater than (>)
  # or less than (<). For example, you can use a size constraint statement
  # to look for query strings that are longer than 100 bytes.
  #
  # If you configure WAF to inspect the request body, WAF inspects only the
  # number of bytes in the body up to the limit for the web ACL and
  # protected resource type. If you know that the request body for your web
  # requests should never exceed the inspection limit, you can use a size
  # constraint statement to block requests that have a larger request body
  # size. For more information about the inspection limits, see `Body` and
  # `JsonBody` settings for the `FieldToMatch` data type.
  #
  # If you choose URI for the value of Part of the request to filter on, the
  # slash (/) in the URI counts as one character. For example, the URI
  # `/logo.jpg` is nine characters long.
  class SizeConstraintStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The part of the web request that you want WAF to inspect.
    member field_to_match : AWS::WAFV2::FieldToMatch, "FieldToMatch", required: true

    # **Required.**
    # The operator to use to compare the request part to the size setting.
    member comparison_operator : (AWS::WAFV2::ComparisonOperator | ::String), "ComparisonOperator", converter: AWS::WAFV2::Converters::ComparisonOperator, required: true

    # **Required.**
    # The size, in byte, to compare to the request part, after any
    # transformations.
    member size : ::Int64, "Size", default: 0_i64, required: true

    # **Required.**
    # Text transformations eliminate some of the unusual formatting that
    # attackers use in web requests in an effort to bypass detection. Text
    # transformations are used in rule match statements, to transform the
    # `FieldToMatch` request component before inspecting it, and they're
    # used in rate-based rule statements, to transform request components
    # before using them as custom aggregation keys. If you specify one or
    # more transformations to apply, WAF performs all transformations on the
    # specified content, starting from the lowest priority setting, and then
    # uses the transformed component contents.
    member text_transformations : ::Array(AWS::WAFV2::TextTransformation), "TextTransformations", required: true

    # Pre-parse text transformations normalize the raw query string before
    # WAF parses it into individual query arguments. They are applied before
    # the standard text transformations. Pre-parse text transformations are
    # only supported when `FieldToMatch` is `SingleQueryArgument` or
    # `AllQueryArguments`. You can specify up to 10 pre-parse text
    # transformations per rule statement.
    member pre_parse_text_transformations : ::Array(AWS::WAFV2::PreParseTextTransformation), "PreParseTextTransformations"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::SizeInspectionLimit, SizeInspectionLimit,
    {Kb8, "KB_8", ""},
    {Kb16, "KB_16", ""},
    {Kb32, "KB_32", ""},
    {Kb48, "KB_48", ""},
    {Kb64, "KB_64", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::SortOrder, SortOrder,
    {Asc, "ASC", ""},
    {Desc, "DESC", ""},
  )

  # Revenue statistics for a single AI bot source, including the bot name,
  # revenue amount, request count, and verification status.
  class SourceStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the AI bot.
    member source_name : ::String, "SourceName", required: true

    # **Required.**
    # The percentage of total revenue from this source.
    member percentage : ::Float64, "Percentage", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The total revenue amount from this source in the specified currency.
    member amount : ::String, "Amount", required: true

    # **Required.**
    # The number of monetized requests from this source.
    member request_count : ::Int64, "RequestCount", default: 0_i64, required: true

    # The category of this AI bot source.
    member source_category : ::String, "SourceCategory"

    # The declared intent of the AI bot (for example, summarize, index, or
    # train).
    member intent : ::String, "Intent"

    # The organization associated with the AI bot.
    member organization : ::String, "Organization"

    # Indicates whether the AI bot's identity was verified — for example,
    # through a cryptographically signed request (Web Bot Auth) or another
    # published verification method. This value is meaningful only when
    # GroupBy is NAME, where each result represents a single, identifiable
    # bot. For all other GroupBy values (CATEGORY, INTENT, ORGANIZATION, or
    # WEBACL), a result aggregates multiple bots that may have different
    # verification states, so Verified is always returned as false and
    # should be ignored. Type and required-ness are unchanged (Boolean,
    # optional).
    member verified : ::Bool, "Verified", default: false

    # The value for the group-by dimension, when grouping is applied.
    member group_by_value : ::String, "GroupByValue"

    define_shape_methods
  end

  # A rule statement that inspects for malicious SQL code. Attackers insert
  # malicious SQL code into web requests to do things like modify your
  # database or extract data from it.
  class SqliMatchStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The part of the web request that you want WAF to inspect.
    member field_to_match : AWS::WAFV2::FieldToMatch, "FieldToMatch", required: true

    # **Required.**
    # Text transformations eliminate some of the unusual formatting that
    # attackers use in web requests in an effort to bypass detection. Text
    # transformations are used in rule match statements, to transform the
    # `FieldToMatch` request component before inspecting it, and they're
    # used in rate-based rule statements, to transform request components
    # before using them as custom aggregation keys. If you specify one or
    # more transformations to apply, WAF performs all transformations on the
    # specified content, starting from the lowest priority setting, and then
    # uses the transformed component contents.
    member text_transformations : ::Array(AWS::WAFV2::TextTransformation), "TextTransformations", required: true

    # Pre-parse text transformations normalize the raw query string before
    # WAF parses it into individual query arguments. They are applied before
    # the standard text transformations. Pre-parse text transformations are
    # only supported when `FieldToMatch` is `SingleQueryArgument` or
    # `AllQueryArguments`. You can specify up to 10 pre-parse text
    # transformations per rule statement.
    member pre_parse_text_transformations : ::Array(AWS::WAFV2::PreParseTextTransformation), "PreParseTextTransformations"

    # The sensitivity that you want WAF to use to inspect for SQL injection
    # attacks.
    #
    # `HIGH` detects more attacks, but might generate more false positives,
    # especially if your web requests frequently contain unusual strings.
    # For information about identifying and mitigating false positives, see
    # [Testing and
    # tuning](https://docs.aws.amazon.com/waf/latest/developerguide/web-acl-testing.html)
    # in the *WAF Developer Guide*.
    #
    # `LOW` is generally a better choice for resources that already have
    # other protections against SQL injection attacks or that have a low
    # tolerance for false positives.
    #
    # Default: `LOW`
    member sensitivity_level : (AWS::WAFV2::SensitivityLevel | ::String), "SensitivityLevel", converter: AWS::WAFV2::Converters::SensitivityLevel

    define_shape_methods
  end

  # The processing guidance for a Rule, used by WAF to determine whether a
  # web request matches the rule.
  #
  # For example specifications, see the examples section of CreateWebACL.
  class Statement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A rule statement that defines a string match search for WAF to apply
    # to web requests. The byte match statement provides the bytes to search
    # for, the location in requests that you want WAF to search, and other
    # settings. The bytes to search for are typically a string that
    # corresponds with ASCII characters. In the WAF console and the
    # developer guide, this is called a string match statement.
    member byte_match_statement : AWS::WAFV2::ByteMatchStatement, "ByteMatchStatement"

    # A rule statement that inspects for malicious SQL code. Attackers
    # insert malicious SQL code into web requests to do things like modify
    # your database or extract data from it.
    member sqli_match_statement : AWS::WAFV2::SqliMatchStatement, "SqliMatchStatement"

    # A rule statement that inspects for cross-site scripting (XSS) attacks.
    # In XSS attacks, the attacker uses vulnerabilities in a benign website
    # as a vehicle to inject malicious client-site scripts into other
    # legitimate web browsers.
    member xss_match_statement : AWS::WAFV2::XssMatchStatement, "XssMatchStatement"

    # A rule statement that compares a number of bytes against the size of a
    # request component, using a comparison operator, such as greater than
    # (>) or less than (<). For example, you can use a size constraint
    # statement to look for query strings that are longer than 100 bytes.
    #
    # If you configure WAF to inspect the request body, WAF inspects only
    # the number of bytes in the body up to the limit for the web ACL and
    # protected resource type. If you know that the request body for your
    # web requests should never exceed the inspection limit, you can use a
    # size constraint statement to block requests that have a larger request
    # body size. For more information about the inspection limits, see
    # `Body` and `JsonBody` settings for the `FieldToMatch` data type.
    #
    # If you choose URI for the value of Part of the request to filter on,
    # the slash (/) in the URI counts as one character. For example, the URI
    # `/logo.jpg` is nine characters long.
    member size_constraint_statement : AWS::WAFV2::SizeConstraintStatement, "SizeConstraintStatement"

    # A rule statement that labels web requests by country and region and
    # that matches against web requests based on country code. A geo match
    # rule labels every request that it inspects regardless of whether it
    # finds a match.
    #
    # - To manage requests only by country, you can use this statement by
    #   itself and specify the countries that you want to match against in
    #   the `CountryCodes` array.
    # - Otherwise, configure your geo match rule with Count action so that
    #   it only labels requests. Then, add one or more label match rules to
    #   run after the geo match rule and configure them to match against the
    #   geographic labels and handle the requests as needed.
    #
    # WAF labels requests using the alpha-2 country and region codes from
    # the International Organization for Standardization (ISO) 3166
    # standard. WAF determines the codes using either the IP address in the
    # web request origin or, if you specify it, the address in the geo match
    # `ForwardedIPConfig`.
    #
    # If you use the web request origin, the label formats are
    # `awswaf:clientip:geo:region:-` and `awswaf:clientip:geo:country:`.
    #
    # If you use a forwarded IP address, the label formats are
    # `awswaf:forwardedip:geo:region:-` and
    # `awswaf:forwardedip:geo:country:`.
    #
    # For additional details, see [Geographic match rule
    # statement](https://docs.aws.amazon.com/waf/latest/developerguide/waf-rule-statement-type-geo-match.html)
    # in the [WAF Developer
    # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
    member geo_match_statement : AWS::WAFV2::GeoMatchStatement, "GeoMatchStatement"

    # A rule statement used to run the rules that are defined in a
    # RuleGroup. To use this, create a rule group with your rules, then
    # provide the ARN of the rule group in this statement.
    #
    # You cannot nest a `RuleGroupReferenceStatement`, for example for use
    # inside a `NotStatement` or `OrStatement`. You cannot use a rule group
    # reference statement inside another rule group. You can only reference
    # a rule group as a top-level statement within a rule that you define in
    # a web ACL.
    member rule_group_reference_statement : AWS::WAFV2::RuleGroupReferenceStatement, "RuleGroupReferenceStatement"

    # A rule statement used to detect web requests coming from particular IP
    # addresses or address ranges. To use this, create an IPSet that
    # specifies the addresses you want to detect, then use the ARN of that
    # set in this statement. To create an IP set, see CreateIPSet.
    #
    # Each IP set rule statement references an IP set. You create and
    # maintain the set independent of your rules. This allows you to use the
    # single set in multiple rules. When you update the referenced set, WAF
    # automatically updates all rules that reference it.
    member ip_set_reference_statement : AWS::WAFV2::IPSetReferenceStatement, "IPSetReferenceStatement"

    # A rule statement used to search web request components for matches
    # with regular expressions. To use this, create a RegexPatternSet that
    # specifies the expressions that you want to detect, then use the ARN of
    # that set in this statement. A web request matches the pattern set rule
    # statement if the request component matches any of the patterns in the
    # set. To create a regex pattern set, see CreateRegexPatternSet.
    #
    # Each regex pattern set rule statement references a regex pattern set.
    # You create and maintain the set independent of your rules. This allows
    # you to use the single set in multiple rules. When you update the
    # referenced set, WAF automatically updates all rules that reference it.
    member regex_pattern_set_reference_statement : AWS::WAFV2::RegexPatternSetReferenceStatement, "RegexPatternSetReferenceStatement"

    # A rate-based rule counts incoming requests and rate limits requests
    # when they are coming at too fast a rate. The rule categorizes requests
    # according to your aggregation criteria, collects them into aggregation
    # instances, and counts and rate limits the requests for each instance.
    #
    # **Note:**
    #
    # If you change any of these settings in a rule that's currently in use,
    # the change resets the rule's rate limiting counts. This can pause the
    # rule's rate limiting activities for up to a minute.
    #
    # You can specify individual aggregation keys, like IP address or HTTP
    # method. You can also specify aggregation key combinations, like IP
    # address and HTTP method, or HTTP method, query argument, and cookie.
    #
    # Each unique set of values for the aggregation keys that you specify is
    # a separate aggregation instance, with the value from each key
    # contributing to the aggregation instance definition.
    #
    # For example, assume the rule evaluates web requests with the following
    # IP address and HTTP method values:
    #
    # - IP address 10.1.1.1, HTTP method POST
    # - IP address 10.1.1.1, HTTP method GET
    # - IP address 127.0.0.0, HTTP method POST
    # - IP address 10.1.1.1, HTTP method GET
    #
    # The rule would create different aggregation instances according to
    # your aggregation criteria, for example:
    #
    # - If the aggregation criteria is just the IP address, then each
    #   individual address is an aggregation instance, and WAF counts
    #   requests separately for each. The aggregation instances and request
    #   counts for our example would be the following: IP address 10.1.1.1:
    #   count 3
    # - IP address 127.0.0.0: count 1
    #
    # If the aggregation criteria is HTTP method, then each individual HTTP
    # method is an aggregation instance. The aggregation instances and
    # request counts for our example would be the following:
    #
    # - HTTP method POST: count 2
    # - HTTP method GET: count 2
    #
    # If the aggregation criteria is IP address and HTTP method, then each
    # IP address and each HTTP method would contribute to the combined
    # aggregation instance. The aggregation instances and request counts for
    # our example would be the following:
    #
    # - IP address 10.1.1.1, HTTP method POST: count 1
    # - IP address 10.1.1.1, HTTP method GET: count 2
    # - IP address 127.0.0.0, HTTP method POST: count 1
    #
    # For any n-tuple of aggregation keys, each unique combination of values
    # for the keys defines a separate aggregation instance, which WAF counts
    # and rate-limits individually.
    #
    # You can optionally nest another statement inside the rate-based
    # statement, to narrow the scope of the rule so that it only counts and
    # rate limits requests that match the nested statement. You can use this
    # nested scope-down statement in conjunction with your aggregation key
    # specifications or you can just count and rate limit all requests that
    # match the scope-down statement, without additional aggregation. When
    # you choose to just manage all requests that match a scope-down
    # statement, the aggregation instance is singular for the rule.
    #
    # You cannot nest a `RateBasedStatement` inside another statement, for
    # example inside a `NotStatement` or `OrStatement`. You can define a
    # `RateBasedStatement` inside a web ACL and inside a rule group.
    #
    # For additional information about the options, see [Rate limiting web
    # requests using rate-based
    # rules](https://docs.aws.amazon.com/waf/latest/developerguide/waf-rate-based-rules.html)
    # in the *WAF Developer Guide*.
    #
    # If you only aggregate on the individual IP address or forwarded IP
    # address, you can retrieve the list of IP addresses that WAF is
    # currently rate limiting for a rule through the API call
    # `GetRateBasedStatementManagedKeys`. This option is not available for
    # other aggregation configurations.
    #
    # WAF tracks and manages web requests separately for each instance of a
    # rate-based rule that you use. For example, if you provide the same
    # rate-based rule settings in two web ACLs, each of the two rule
    # statements represents a separate instance of the rate-based rule and
    # gets its own tracking and management by WAF. If you define a
    # rate-based rule inside a rule group, and then use that rule group in
    # multiple places, each use creates a separate instance of the
    # rate-based rule that gets its own tracking and management by WAF.
    member rate_based_statement : AWS::WAFV2::RateBasedStatement, "RateBasedStatement"

    # A logical rule statement used to combine other rule statements with
    # AND logic. You provide more than one Statement within the
    # `AndStatement`.
    member and_statement : AWS::WAFV2::AndStatement, "AndStatement"

    # A logical rule statement used to combine other rule statements with OR
    # logic. You provide more than one Statement within the `OrStatement`.
    member or_statement : AWS::WAFV2::OrStatement, "OrStatement"

    # A logical rule statement used to negate the results of another rule
    # statement. You provide one Statement within the `NotStatement`.
    member not_statement : AWS::WAFV2::NotStatement, "NotStatement"

    # A rule statement used to run the rules that are defined in a managed
    # rule group. To use this, provide the vendor name and the name of the
    # rule group in this statement. You can retrieve the required names by
    # calling ListAvailableManagedRuleGroups.
    #
    # You cannot nest a `ManagedRuleGroupStatement`, for example for use
    # inside a `NotStatement` or `OrStatement`. You cannot use a managed
    # rule group inside another rule group. You can only reference a managed
    # rule group as a top-level statement within a rule that you define in a
    # web ACL.
    #
    # **Note:**
    #
    # You are charged additional fees when you use the WAF Bot Control
    # managed rule group `AWSManagedRulesBotControlRuleSet`, the WAF Fraud
    # Control account takeover prevention (ATP) managed rule group
    # `AWSManagedRulesATPRuleSet`, or the WAF Fraud Control account creation
    # fraud prevention (ACFP) managed rule group
    # `AWSManagedRulesACFPRuleSet`. For more information, see [WAF
    # Pricing](http://aws.amazon.com/waf/pricing/).
    member managed_rule_group_statement : AWS::WAFV2::ManagedRuleGroupStatement, "ManagedRuleGroupStatement"

    # A rule statement to match against labels that have been added to the
    # web request by rules that have already run in the web ACL.
    #
    # The label match statement provides the label or namespace string to
    # search for. The label string can represent a part or all of the fully
    # qualified label name that had been added to the web request. Fully
    # qualified labels have a prefix, optional namespaces, and label name.
    # The prefix identifies the rule group or web ACL context of the rule
    # that added the label. If you do not provide the fully qualified name
    # in your label match string, WAF performs the search for labels that
    # were added in the same context as the label match statement.
    member label_match_statement : AWS::WAFV2::LabelMatchStatement, "LabelMatchStatement"

    # A rule statement used to search web request components for a match
    # against a single regular expression.
    member regex_match_statement : AWS::WAFV2::RegexMatchStatement, "RegexMatchStatement"

    # A rule statement that inspects web traffic based on the Autonomous
    # System Number (ASN) associated with the request's IP address.
    #
    # For additional details, see [ASN match rule
    # statement](https://docs.aws.amazon.com/waf/latest/developerguide/waf-rule-statement-type-asn-match.html)
    # in the [WAF Developer
    # Guide](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html).
    member asn_match_statement : AWS::WAFV2::AsnMatchStatement, "AsnMatchStatement"

    define_shape_methods
  end

  # A tag associated with an Amazon Web Services resource. Tags are
  # key:value pairs that you can use to categorize and manage your
  # resources, for purposes like billing or other management. Typically, the
  # tag key represents a category, such as "environment", and the tag value
  # represents a specific value within that category, such as "test,"
  # "development," or "production". Or you might set the tag key to
  # "customer" and the value to the customer name or ID. You can specify one
  # or more tags to add to each Amazon Web Services resource, up to 50 tags
  # for a resource.
  #
  # You can tag the Amazon Web Services resources that you manage through
  # WAF: web ACLs, rule groups, IP sets, and regex pattern sets. You can't
  # manage or view tags through the WAF console.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Part of the key:value pair that defines a tag. You can use a tag key
    # to describe a category of information, such as "customer." Tag keys
    # are case-sensitive.
    member key : ::String, "Key", required: true

    # **Required.**
    # Part of the key:value pair that defines a tag. You can use a tag value
    # to describe a specific value within a category, such as "companyA" or
    # "companyB." Tag values are case-sensitive.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # The collection of tagging definitions for an Amazon Web Services
  # resource. Tags are key:value pairs that you can use to categorize and
  # manage your resources, for purposes like billing or other management.
  # Typically, the tag key represents a category, such as "environment", and
  # the tag value represents a specific value within that category, such as
  # "test," "development," or "production". Or you might set the tag key to
  # "customer" and the value to the customer name or ID. You can specify one
  # or more tags to add to each Amazon Web Services resource, up to 50 tags
  # for a resource.
  #
  # You can tag the Amazon Web Services resources that you manage through
  # WAF: web ACLs, rule groups, IP sets, and regex pattern sets. You can't
  # manage or view tags through the WAF console.
  class TagInfoForResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceARN"

    # The array of Tag objects defined for the resource.
    member tag_list : ::Array(AWS::WAFV2::Tag), "TagList"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # An array of key:value pairs to associate with the resource.
    member tags : ::Array(AWS::WAFV2::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Text transformations eliminate some of the unusual formatting that
  # attackers use in web requests in an effort to bypass detection.
  class TextTransformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Sets the relative processing order for multiple transformations. WAF
    # processes all transformations, from lowest priority to highest, before
    # inspecting the transformed content. The priorities don't need to be
    # consecutive, but they must all be different.
    member priority : ::Int32, "Priority", default: 0, required: true

    # **Required.**
    # For detailed descriptions of each of the transformation types, see
    # [Text
    # transformations](https://docs.aws.amazon.com/waf/latest/developerguide/waf-rule-statement-transformation.html)
    # in the *WAF Developer Guide*.
    member type_ : (AWS::WAFV2::TextTransformationType | ::String), "Type", converter: AWS::WAFV2::Converters::TextTransformationType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::TextTransformationType, TextTransformationType,
    {None, "NONE", ""},
    {CompressWhiteSpace, "COMPRESS_WHITE_SPACE", ""},
    {HtmlEntityDecode, "HTML_ENTITY_DECODE", ""},
    {Lowercase, "LOWERCASE", ""},
    {CmdLine, "CMD_LINE", ""},
    {UrlDecode, "URL_DECODE", ""},
    {Base64Decode, "BASE64_DECODE", ""},
    {HexDecode, "HEX_DECODE", ""},
    {Md5, "MD5", ""},
    {ReplaceComments, "REPLACE_COMMENTS", ""},
    {EscapeSeqDecode, "ESCAPE_SEQ_DECODE", ""},
    {SqlHexDecode, "SQL_HEX_DECODE", ""},
    {CssDecode, "CSS_DECODE", ""},
    {JsDecode, "JS_DECODE", ""},
    {NormalizePath, "NORMALIZE_PATH", ""},
    {NormalizePathWin, "NORMALIZE_PATH_WIN", ""},
    {RemoveNulls, "REMOVE_NULLS", ""},
    {ReplaceNulls, "REPLACE_NULLS", ""},
    {Base64DecodeExt, "BASE64_DECODE_EXT", ""},
    {UrlDecodeUni, "URL_DECODE_UNI", ""},
    {Utf8ToUnicode, "UTF8_TO_UNICODE", ""},
    {RemoveWhitespace, "REMOVE_WHITESPACE", ""},
    {Trim, "TRIM", ""},
    {TrimLeft, "TRIM_LEFT", ""},
    {TrimRight, "TRIM_RIGHT", ""},
    {RemoveCommentsChar, "REMOVE_COMMENTS_CHAR", ""},
    {Uppercase, "UPPERCASE", ""},
    {CmdLineWin, "CMD_LINE_WIN", ""},
    {CmdLineUnix, "CMD_LINE_UNIX", ""},
    {JsDecodeExt, "JS_DECODE_EXT", ""},
    {Sha256, "SHA256", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::TimeSeriesStatisticType, TimeSeriesStatisticType,
    {DateHistogram, "DATE_HISTOGRAM", ""},
    {PaymentTraffic, "PAYMENT_TRAFFIC", ""},
  )

  # In a GetSampledRequests request, the `StartTime` and `EndTime` objects
  # specify the time range for which you want WAF to return a sample of web
  # requests.
  #
  # You must specify the times in Coordinated Universal Time (UTC) format.
  # UTC format includes the special designator, `Z`. For example,
  # `"2016-09-27T14:50Z"`. You can specify any time range in the previous
  # three hours.
  #
  # In a GetSampledRequests response, the `StartTime` and `EndTime` objects
  # specify the time range for which WAF actually returned a sample of web
  # requests. WAF gets the specified number of requests from among the first
  # 5,000 requests that your Amazon Web Services resource receives during
  # the specified time period. If your resource receives more than 5,000
  # requests during that period, WAF stops sampling after the 5,000th
  # request. In that case, `EndTime` is the time that WAF received the
  # 5,000th request.
  class TimeWindow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The beginning of the time range from which you want
    # `GetSampledRequests` to return a sample of the requests that your
    # Amazon Web Services resource received. You must specify the times in
    # Coordinated Universal Time (UTC) format. UTC format includes the
    # special designator, `Z`. For example, `"2016-09-27T14:50Z"`. You can
    # specify any time range in the previous three hours.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end of the time range from which you want `GetSampledRequests` to
    # return a sample of the requests that your Amazon Web Services resource
    # received. You must specify the times in Coordinated Universal Time
    # (UTC) format. UTC format includes the special designator, `Z`. For
    # example, `"2016-09-27T14:50Z"`. You can specify any time range in the
    # previous three hours.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # An array of keys identifying the tags to disassociate from the
    # resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateIPSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the IP set. You cannot change the name of an `IPSet` after
    # you create it.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # A unique identifier for the set. This ID is returned in the responses
    # to create and list commands. You provide it to operations like update
    # and delete.
    member id : ::String, "Id", required: true

    # A description of the IP set that helps with identification.
    member description : ::String, "Description"

    # **Required.**
    # Contains an array of strings that specifies zero or more IP addresses
    # or blocks of IP addresses that you want WAF to inspect for in incoming
    # requests. All addresses must be specified using Classless Inter-Domain
    # Routing (CIDR) notation. WAF supports all IPv4 and IPv6 CIDR ranges
    # except for `/0`.
    #
    # Example address strings:
    #
    # - For requests that originated from the IP address 192.0.2.44, specify
    #   `192.0.2.44/32`.
    # - For requests that originated from IP addresses from 192.0.2.0 to
    #   192.0.2.255, specify `192.0.2.0/24`.
    # - For requests that originated from the IP address
    #   1111:0000:0000:0000:0000:0000:0000:0111, specify
    #   `1111:0000:0000:0000:0000:0000:0000:0111/128`.
    # - For requests that originated from IP addresses
    #   1111:0000:0000:0000:0000:0000:0000:0000 to
    #   1111:0000:0000:0000:ffff:ffff:ffff:ffff, specify
    #   `1111:0000:0000:0000:0000:0000:0000:0000/64`.
    #
    # For more information about CIDR notation, see the Wikipedia entry
    # [Classless Inter-Domain
    # Routing](https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing).
    #
    # Example JSON `Addresses` specifications:
    #
    # - Empty array: `"Addresses": []`
    # - Array with one address: `"Addresses": ["192.0.2.44/32"]`
    # - Array with three addresses: `"Addresses": ["192.0.2.44/32",
    #   "192.0.2.0/24", "192.0.0.0/16"]`
    # - INVALID specification: `"Addresses": [""]` INVALID
    member addresses : ::Array(::String), "Addresses", required: true

    # **Required.**
    # A token used for optimistic locking. WAF returns a token to your `get`
    # and `list` requests, to mark the state of the entity at the time of
    # the request. To make changes to the entity associated with the token,
    # you provide the token to operations like `update` and `delete`. WAF
    # uses the token to ensure that no changes have been made to the entity
    # since you last retrieved it. If a change has been made, the update
    # fails with a `WAFOptimisticLockException`. If this happens, perform
    # another `get`, and use the new token returned by that operation.
    member lock_token : ::String, "LockToken", required: true

    define_shape_methods
  end

  class UpdateIPSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token used for optimistic locking. WAF returns this token to your
    # `update` requests. You use `NextLockToken` in the same manner as you
    # use `LockToken`.
    member next_lock_token : ::String, "NextLockToken"

    define_shape_methods
  end

  class UpdateManagedRuleSetVersionExpiryDateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the managed rule set. You use this, along with the rule
    # set ID, to identify the rule set.
    #
    # This name is assigned to the corresponding managed rule group, which
    # your customers can access and use.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # A unique identifier for the managed rule set. The ID is returned in
    # the responses to commands like `list`. You provide it to operations
    # like `get` and `update`.
    member id : ::String, "Id", required: true

    # **Required.**
    # A token used for optimistic locking. WAF returns a token to your `get`
    # and `list` requests, to mark the state of the entity at the time of
    # the request. To make changes to the entity associated with the token,
    # you provide the token to operations like `update` and `delete`. WAF
    # uses the token to ensure that no changes have been made to the entity
    # since you last retrieved it. If a change has been made, the update
    # fails with a `WAFOptimisticLockException`. If this happens, perform
    # another `get`, and use the new token returned by that operation.
    member lock_token : ::String, "LockToken", required: true

    # **Required.**
    # The version that you want to remove from your list of offerings for
    # the named managed rule group.
    member version_to_expire : ::String, "VersionToExpire", required: true

    # **Required.**
    # The time that you want the version to expire.
    #
    # Times are in Coordinated Universal Time (UTC) format. UTC format
    # includes the special designator, Z. For example, "2016-09-27T14:50Z".
    member expiry_timestamp : ::Time, "ExpiryTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class UpdateManagedRuleSetVersionExpiryDateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version that is set to expire.
    member expiring_version : ::String, "ExpiringVersion"

    # The time that the version will expire.
    #
    # Times are in Coordinated Universal Time (UTC) format. UTC format
    # includes the special designator, Z. For example, "2016-09-27T14:50Z".
    member expiry_timestamp : ::Time, "ExpiryTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # A token used for optimistic locking. WAF returns a token to your `get`
    # and `list` requests, to mark the state of the entity at the time of
    # the request. To make changes to the entity associated with the token,
    # you provide the token to operations like `update` and `delete`. WAF
    # uses the token to ensure that no changes have been made to the entity
    # since you last retrieved it. If a change has been made, the update
    # fails with a `WAFOptimisticLockException`. If this happens, perform
    # another `get`, and use the new token returned by that operation.
    member next_lock_token : ::String, "NextLockToken"

    define_shape_methods
  end

  class UpdateRegexPatternSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the set. You cannot change the name after you create the
    # set.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # A unique identifier for the set. This ID is returned in the responses
    # to create and list commands. You provide it to operations like update
    # and delete.
    member id : ::String, "Id", required: true

    # A description of the set that helps with identification.
    member description : ::String, "Description"

    # **Required.**
    member regular_expression_list : ::Array(AWS::WAFV2::Regex), "RegularExpressionList", required: true

    # **Required.**
    # A token used for optimistic locking. WAF returns a token to your `get`
    # and `list` requests, to mark the state of the entity at the time of
    # the request. To make changes to the entity associated with the token,
    # you provide the token to operations like `update` and `delete`. WAF
    # uses the token to ensure that no changes have been made to the entity
    # since you last retrieved it. If a change has been made, the update
    # fails with a `WAFOptimisticLockException`. If this happens, perform
    # another `get`, and use the new token returned by that operation.
    member lock_token : ::String, "LockToken", required: true

    define_shape_methods
  end

  class UpdateRegexPatternSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token used for optimistic locking. WAF returns this token to your
    # `update` requests. You use `NextLockToken` in the same manner as you
    # use `LockToken`.
    member next_lock_token : ::String, "NextLockToken"

    define_shape_methods
  end

  class UpdateRuleGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the rule group. You cannot change the name of a rule group
    # after you create it.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # A unique identifier for the rule group. This ID is returned in the
    # responses to create and list commands. You provide it to operations
    # like update and delete.
    member id : ::String, "Id", required: true

    # A description of the rule group that helps with identification.
    member description : ::String, "Description"

    # The Rule statements used to identify the web requests that you want to
    # manage. Each rule includes one top-level statement that WAF uses to
    # identify matching web requests, and parameters that govern how WAF
    # handles them.
    member rules : ::Array(AWS::WAFV2::Rule), "Rules"

    # **Required.**
    # Defines and enables Amazon CloudWatch metrics and web request sample
    # collection.
    member visibility_config : AWS::WAFV2::VisibilityConfig, "VisibilityConfig", required: true

    # **Required.**
    # A token used for optimistic locking. WAF returns a token to your `get`
    # and `list` requests, to mark the state of the entity at the time of
    # the request. To make changes to the entity associated with the token,
    # you provide the token to operations like `update` and `delete`. WAF
    # uses the token to ensure that no changes have been made to the entity
    # since you last retrieved it. If a change has been made, the update
    # fails with a `WAFOptimisticLockException`. If this happens, perform
    # another `get`, and use the new token returned by that operation.
    member lock_token : ::String, "LockToken", required: true

    # A map of custom response keys and content bodies. When you create a
    # rule with a block action, you can send a custom response to the web
    # request. You define these for the rule group, and then use them in the
    # rules that you define in the rule group.
    #
    # For information about customizing web requests and responses, see
    # [Customizing web requests and responses in
    # WAF](https://docs.aws.amazon.com/waf/latest/developerguide/waf-custom-request-response.html)
    # in the *WAF Developer Guide*.
    #
    # For information about the limits on count and size for custom request
    # and response settings, see [WAF
    # quotas](https://docs.aws.amazon.com/waf/latest/developerguide/limits.html)
    # in the *WAF Developer Guide*.
    member custom_response_bodies : ::Hash(::String, AWS::WAFV2::CustomResponseBody), "CustomResponseBodies"

    # The monetization configuration for the rule group. Provide this when
    # any rule in the rule group uses the `Monetize` action.
    member monetization_config : AWS::WAFV2::MonetizationConfig, "MonetizationConfig"

    define_shape_methods
  end

  class UpdateRuleGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token used for optimistic locking. WAF returns this token to your
    # `update` requests. You use `NextLockToken` in the same manner as you
    # use `LockToken`.
    member next_lock_token : ::String, "NextLockToken"

    define_shape_methods
  end

  class UpdateWebACLRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the web ACL. You cannot change the name of a web ACL after
    # you create it.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies whether this is for a global resource type, such as a Amazon
    # CloudFront distribution. For an Amplify or Amazon Web Services Amplify
    # Gen 3 application, use `CLOUDFRONT`.
    #
    # To work with CloudFront, you must also specify the Region US East (N.
    # Virginia) as follows:
    #
    # - CLI - Specify the Region when you use the CloudFront scope:
    #   `--scope=CLOUDFRONT --region=us-east-1`.
    # - API and SDKs - For all calls, use the Region endpoint us-east-1.
    member scope : (AWS::WAFV2::Scope | ::String), "Scope", converter: AWS::WAFV2::Converters::Scope, required: true

    # **Required.**
    # The unique identifier for the web ACL. This ID is returned in the
    # responses to create and list commands. You provide it to operations
    # like update and delete.
    member id : ::String, "Id", required: true

    # **Required.**
    # The action to perform if none of the `Rules` contained in the `WebACL`
    # match.
    member default_action : AWS::WAFV2::DefaultAction, "DefaultAction", required: true

    # A description of the web ACL that helps with identification.
    member description : ::String, "Description"

    # The Rule statements used to identify the web requests that you want to
    # manage. Each rule includes one top-level statement that WAF uses to
    # identify matching web requests, and parameters that govern how WAF
    # handles them.
    member rules : ::Array(AWS::WAFV2::Rule), "Rules"

    # **Required.**
    # Defines and enables Amazon CloudWatch metrics and web request sample
    # collection.
    member visibility_config : AWS::WAFV2::VisibilityConfig, "VisibilityConfig", required: true

    # Specifies data protection to apply to the web request data for the web
    # ACL. This is a web ACL level data protection option.
    #
    # The data protection that you configure for the web ACL alters the data
    # that's available for any other data collection activity, including
    # your WAF logging destinations, web ACL request sampling, and Amazon
    # Security Lake data collection and management. Your other option for
    # data protection is in the logging configuration, which only affects
    # logging.
    member data_protection_config : AWS::WAFV2::DataProtectionConfig, "DataProtectionConfig"

    # **Required.**
    # A token used for optimistic locking. WAF returns a token to your `get`
    # and `list` requests, to mark the state of the entity at the time of
    # the request. To make changes to the entity associated with the token,
    # you provide the token to operations like `update` and `delete`. WAF
    # uses the token to ensure that no changes have been made to the entity
    # since you last retrieved it. If a change has been made, the update
    # fails with a `WAFOptimisticLockException`. If this happens, perform
    # another `get`, and use the new token returned by that operation.
    member lock_token : ::String, "LockToken", required: true

    # A map of custom response keys and content bodies. When you create a
    # rule with a block action, you can send a custom response to the web
    # request. You define these for the web ACL, and then use them in the
    # rules and default actions that you define in the web ACL.
    #
    # For information about customizing web requests and responses, see
    # [Customizing web requests and responses in
    # WAF](https://docs.aws.amazon.com/waf/latest/developerguide/waf-custom-request-response.html)
    # in the *WAF Developer Guide*.
    #
    # For information about the limits on count and size for custom request
    # and response settings, see [WAF
    # quotas](https://docs.aws.amazon.com/waf/latest/developerguide/limits.html)
    # in the *WAF Developer Guide*.
    member custom_response_bodies : ::Hash(::String, AWS::WAFV2::CustomResponseBody), "CustomResponseBodies"

    # Specifies how WAF should handle `CAPTCHA` evaluations for rules that
    # don't have their own `CaptchaConfig` settings. If you don't specify
    # this, WAF uses its default settings for `CaptchaConfig`.
    member captcha_config : AWS::WAFV2::CaptchaConfig, "CaptchaConfig"

    # Specifies how WAF should handle challenge evaluations for rules that
    # don't have their own `ChallengeConfig` settings. If you don't specify
    # this, WAF uses its default settings for `ChallengeConfig`.
    member challenge_config : AWS::WAFV2::ChallengeConfig, "ChallengeConfig"

    # Specifies the domains that WAF should accept in a web request token.
    # This enables the use of tokens across multiple protected websites.
    # When WAF provides a token, it uses the domain of the Amazon Web
    # Services resource that the web ACL is protecting. If you don't specify
    # a list of token domains, WAF accepts tokens only for the domain of the
    # protected resource. With a token domain list, WAF accepts the
    # resource's host domain plus all domains in the token domain list,
    # including their prefixed subdomains.
    #
    # Example JSON: `"TokenDomains": { "mywebsite.com", "myotherwebsite.com"
    # }`
    #
    # Public suffixes aren't allowed. For example, you can't use `gov.au` or
    # `co.uk` as token domains.
    member token_domains : ::Array(::String), "TokenDomains"

    # Specifies custom configurations for the associations between the web
    # ACL and protected resources.
    #
    # Use this to customize the maximum size of the request body that your
    # protected resources forward to WAF for inspection. You can customize
    # this setting for Application Load Balancer, CloudFront, API Gateway,
    # Amazon Cognito, App Runner, Verified Access, or Elastic Load Balancing
    # for Envoy resources. The default setting is 8 KB (8,192 bytes) for
    # Application Load Balancer and 16 KB (16,384 bytes) for the other
    # resource types.
    #
    # **Note:**
    #
    # You are charged additional fees when your protected resources forward
    # body sizes that are larger than the default. For more information, see
    # [WAF Pricing](http://aws.amazon.com/waf/pricing/).
    #
    # For AppSync, the limit is fixed at 8 KB (8,192 bytes).
    #
    # You can also use this to have your CloudFront distributions insert the
    # WAF challenge JavaScript SDK into the HTML responses that they return.
    # For more information, see the `ChallengeJavascriptSdkInjection`
    # setting.
    member association_config : AWS::WAFV2::AssociationConfig, "AssociationConfig"

    # Specifies the type of DDoS protection to apply to web request data for
    # a web ACL. For most scenarios, it is recommended to use the default
    # protection level, `ACTIVE_UNDER_DDOS`. If a web ACL is associated with
    # multiple Application Load Balancers, the changes you make to DDoS
    # protection in that web ACL will apply to all associated Application
    # Load Balancers.
    member on_source_d_do_s_protection_config : AWS::WAFV2::OnSourceDDoSProtectionConfig, "OnSourceDDoSProtectionConfig"

    # Configures the ability for the WAF console to store and retrieve
    # application attributes. Application attributes help WAF give
    # recommendations for protection packs.
    #
    # When using `UpdateWebACL`, `ApplicationConfig` follows these rules:
    #
    # - If you omit `ApplicationConfig` from the request, all existing
    #   entries in the web ACL are retained.
    # - If you include `ApplicationConfig`, entries must match the existing
    #   values exactly. Any attempt to modify existing entries will result
    #   in an error.
    member application_config : AWS::WAFV2::ApplicationConfig, "ApplicationConfig"

    # The monetization configuration for the web ACL. Provide this when any
    # rule in the web ACL uses the `Monetize` action.
    member monetization_config : AWS::WAFV2::MonetizationConfig, "MonetizationConfig"

    # Specifies the security analytics configuration for the web ACL. For
    # more information, see AnalyticsConfig.
    member analytics_config : AWS::WAFV2::AnalyticsConfig, "AnalyticsConfig"

    define_shape_methods
  end

  class UpdateWebACLResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token used for optimistic locking. WAF returns this token to your
    # `update` requests. You use `NextLockToken` in the same manner as you
    # use `LockToken`.
    member next_lock_token : ::String, "NextLockToken"

    define_shape_methods
  end

  # Inspect fragments of the request URI. You can specify the parts of the
  # URI fragment to inspect and you can narrow the set of URI fragments to
  # inspect by including or excluding specific keys.
  #
  # This is used to indicate the web request component to inspect, in the
  # FieldToMatch specification.
  #
  # Example JSON: `"UriFragment": { "MatchPattern": { "All": {} },
  # "MatchScope": "KEY", "OversizeHandling": "MATCH" }`
  class UriFragment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # What WAF should do if it fails to completely parse the JSON body. The
    # options are the following:
    #
    # - `EVALUATE_AS_STRING` - Inspect the body as plain text. WAF applies
    #   the text transformations and inspection criteria that you defined
    #   for the JSON inspection to the body text string.
    # - `MATCH` - Treat the web request as matching the rule statement. WAF
    #   applies the rule action to the request.
    # - `NO_MATCH` - Treat the web request as not matching the rule
    #   statement.
    #
    # If you don't provide this setting, WAF parses and evaluates the
    # content only up to the first parsing failure that it encounters.
    #
    # Example JSON: `{ "UriFragment": { "FallbackBehavior": "MATCH"} }`
    #
    # **Note:**
    #
    # WAF parsing doesn't fully validate the input JSON string, so parsing
    # can succeed even for invalid JSON. When parsing succeeds, WAF doesn't
    # apply the fallback behavior. For more information, see [JSON
    # body](https://docs.aws.amazon.com/waf/latest/developerguide/waf-rule-statement-fields-list.html#waf-rule-statement-request-component-json-body)
    # in the *WAF Developer Guide*.
    member fallback_behavior : (AWS::WAFV2::FallbackBehavior | ::String), "FallbackBehavior", converter: AWS::WAFV2::Converters::FallbackBehavior

    define_shape_methods
  end

  # Inspect the path component of the URI of the web request. This is the
  # part of the web request that identifies a resource. For example,
  # `/images/daily-ad.jpg`.
  #
  # This is used in the FieldToMatch specification for some web request
  # component types.
  #
  # JSON specification: `"UriPath": {}`
  class UriPath
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WAFV2::UsageOfAction, UsageOfAction,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The name of the field in the request payload that contains your
  # customer's username.
  #
  # This data type is used in the `RequestInspection` and
  # `RequestInspectionACFP` data types.
  class UsernameField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the username field.
    #
    # How you specify this depends on the request inspection payload type.
    #
    # - For JSON payloads, specify the field name in JSON pointer syntax.
    #   For information about the JSON Pointer syntax, see the Internet
    #   Engineering Task Force (IETF) documentation [JavaScript Object
    #   Notation (JSON) Pointer](https://tools.ietf.org/html/rfc6901). For
    #   example, for the JSON payload `{ "form": { "username":
    #   "THE_USERNAME" } }`, the username field specification is
    #   `/form/username`.
    # - For form encoded payload types, use the HTML form names. For
    #   example, for an HTML form with the input element named `username1`,
    #   the username field specification is `username1`
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  # A version of the named managed rule group, that the rule group's vendor
  # publishes for use by customers.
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
  class VersionToPublish
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the vendor's rule group that's used
    # in the published managed rule group version.
    member associated_rule_group_arn : ::String, "AssociatedRuleGroupArn"

    # The amount of time the vendor expects this version of the managed rule
    # group to last, in days.
    member forecasted_lifetime : ::Int32, "ForecastedLifetime"

    define_shape_methods
  end

  # Defines and enables Amazon CloudWatch metrics and web request sample
  # collection.
  class VisibilityConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates whether WAF should store a sampling of the web requests that
    # match the rules. You can view the sampled requests through the WAF
    # console.
    #
    # If you configure data protection for the web ACL, the protection
    # applies to the web ACL's sampled web request data.
    #
    # **Note:**
    #
    # Request sampling doesn't provide a field redaction option, and any
    # field redaction that you specify in your logging configuration doesn't
    # affect sampling. You can only exclude fields from request sampling by
    # disabling sampling in the web ACL visibility configuration or by
    # configuring data protection for the web ACL.
    member sampled_requests_enabled : ::Bool, "SampledRequestsEnabled", default: false, required: true

    # **Required.**
    # Indicates whether the associated resource sends metrics to Amazon
    # CloudWatch. For the list of available metrics, see [WAF
    # Metrics](https://docs.aws.amazon.com/waf/latest/developerguide/monitoring-cloudwatch.html#waf-metrics)
    # in the *WAF Developer Guide*.
    #
    # For web ACLs, the metrics are for web requests that have the web ACL
    # default action applied. WAF applies the default action to web requests
    # that pass the inspection of all rules in the web ACL without being
    # either allowed or blocked. For more information, see [The web ACL
    # default
    # action](https://docs.aws.amazon.com/waf/latest/developerguide/web-acl-default-action.html)
    # in the *WAF Developer Guide*.
    member cloud_watch_metrics_enabled : ::Bool, "CloudWatchMetricsEnabled", default: false, required: true

    # **Required.**
    # A name of the Amazon CloudWatch metric dimension. The name can contain
    # only the characters: A-Z, a-z, 0-9, - (hyphen), and _ (underscore).
    # The name can be from one to 128 characters long. It can't contain
    # whitespace or metric names that are reserved for WAF, for example
    # `All` and `Default_Action`.
    member metric_name : ::String, "MetricName", required: true

    define_shape_methods
  end

  struct WAFAssociatedItemExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # WAF couldn’t perform the operation because your resource is being used
  # by another resource or it’s associated with another resource.
  class WAFAssociatedItemException < ServiceError
    json_error WAFAssociatedItemExceptionPayload, message: message, message_key: "Message"
  end

  struct WAFConfigurationWarningExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation failed because you are inspecting the web request body,
  # headers, or cookies without specifying how to handle oversize
  # components. Rules that inspect the body must either provide an
  # `OversizeHandling` configuration or they must be preceded by a
  # `SizeConstraintStatement` that blocks the body content from being too
  # large. Rules that inspect the headers or cookies must provide an
  # `OversizeHandling` configuration.
  #
  # Provide the handling configuration and retry your operation.
  #
  # Alternately, you can suppress this warning by adding the following tag
  # to the resource that you provide to this operation: `Tag`
  # (key:`WAF:OversizeFieldsHandlingConstraintOptOut`, value:`true`).
  class WAFConfigurationWarningException < ServiceError
    json_error WAFConfigurationWarningExceptionPayload, message: message, message_key: "Message"
  end

  struct WAFDuplicateItemExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # WAF couldn’t perform the operation because the resource that you tried
  # to save is a duplicate of an existing one.
  class WAFDuplicateItemException < ServiceError
    json_error WAFDuplicateItemExceptionPayload, message: message, message_key: "Message"
  end

  struct WAFExpiredManagedRuleGroupVersionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation failed because the specified version for the managed rule
  # group has expired. You can retrieve the available versions for the
  # managed rule group by calling ListAvailableManagedRuleGroupVersions.
  class WAFExpiredManagedRuleGroupVersionException < ServiceError
    json_error WAFExpiredManagedRuleGroupVersionExceptionPayload, message: message, message_key: "Message"
  end

  struct WAFFeatureNotIncludedInPricingPlanExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The names of the disallowed WAF features.
    member disallowed_features : ::Array(AWS::WAFV2::DisallowedFeature), "DisallowedFeatures"

    define_shape_methods
  end

  # The operation failed because the specified WAF feature isn't supported
  # by the CloudFront pricing plan associated with the web ACL.
  class WAFFeatureNotIncludedInPricingPlanException < ServiceError
    json_error WAFFeatureNotIncludedInPricingPlanExceptionPayload, message: message, message_key: "Message"
  end

  struct WAFInternalErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Your request is valid, but WAF couldn’t perform the operation because
  # of a system problem. Retry your request.
  class WAFInternalErrorException < ServiceError
    json_error WAFInternalErrorExceptionPayload, message: message, message_key: "Message"
  end

  struct WAFInvalidOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation isn't valid.
  class WAFInvalidOperationException < ServiceError
    json_error WAFInvalidOperationExceptionPayload, message: message, message_key: "Message"
  end

  struct WAFInvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The settings where the invalid parameter was found.
    member field : (AWS::WAFV2::ParameterExceptionField | ::String), "Field", converter: AWS::WAFV2::Converters::ParameterExceptionField

    # The invalid parameter that resulted in the exception.
    member parameter : ::String, "Parameter"

    # Additional information about the exception.
    member reason : ::String, "Reason"

    define_shape_methods
  end

  # The operation failed because WAF didn't recognize a parameter in the
  # request. For example:
  #
  # - You specified a parameter name or value that isn't valid.
  # - Your nested statement isn't valid. You might have tried to nest a
  #   statement that can’t be nested.
  # - You tried to update a `WebACL` with a `DefaultAction` that isn't among
  #   the types available at DefaultAction.
  # - Your request references an ARN that is malformed, or corresponds to a
  #   resource with which a web ACL can't be associated.
  class WAFInvalidParameterException < ServiceError
    json_error WAFInvalidParameterExceptionPayload, message: message, message_key: "message"
  end

  struct WAFInvalidPermissionPolicyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation failed because the specified policy isn't in the proper
  # format.
  #
  # The policy specifications must conform to the following:
  #
  # - The policy must be composed using IAM Policy version 2012-10-17.
  # - The policy must include specifications for `Effect`, `Action`, and
  #   `Principal`.
  # - `Effect` must specify `Allow`.
  # - `Action` must specify `wafv2:CreateWebACL`, `wafv2:UpdateWebACL`, and
  #   `wafv2:PutFirewallManagerRuleGroups` and may optionally specify
  #   `wafv2:GetRuleGroup`. WAF rejects any extra actions or wildcard
  #   actions in the policy.
  # - The policy must not include a `Resource` parameter.
  #
  # For more information, see [IAM
  # Policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies.html).
  class WAFInvalidPermissionPolicyException < ServiceError
    json_error WAFInvalidPermissionPolicyExceptionPayload, message: message, message_key: "Message"
  end

  struct WAFInvalidResourceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # WAF couldn’t perform the operation because the resource that you
  # requested isn’t valid. Check the resource, and try again.
  class WAFInvalidResourceException < ServiceError
    json_error WAFInvalidResourceExceptionPayload, message: message, message_key: "Message"
  end

  struct WAFLimitsExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # Source type for the exception.
    member source_type : ::String, "SourceType"

    define_shape_methods
  end

  # WAF couldn’t perform the operation because you exceeded your resource
  # limit. For example, the maximum number of `WebACL` objects that you can
  # create for an Amazon Web Services account. For more information, see
  # [WAF
  # quotas](https://docs.aws.amazon.com/waf/latest/developerguide/limits.html)
  # in the *WAF Developer Guide*.
  class WAFLimitsExceededException < ServiceError
    json_error WAFLimitsExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct WAFLogDestinationPermissionIssueExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation failed because you don't have the permissions that your
  # logging configuration requires. For information, see [Logging web ACL
  # traffic
  # information](https://docs.aws.amazon.com/waf/latest/developerguide/logging.html)
  # in the *WAF Developer Guide*.
  class WAFLogDestinationPermissionIssueException < ServiceError
    json_error WAFLogDestinationPermissionIssueExceptionPayload, message: message, message_key: "Message"
  end

  struct WAFNonexistentItemExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # WAF couldn’t perform the operation because your resource doesn't
  # exist. If you've just created a resource that you're using in this
  # operation, you might just need to wait a few minutes. It can take from a
  # few seconds to a number of minutes for changes to propagate.
  class WAFNonexistentItemException < ServiceError
    json_error WAFNonexistentItemExceptionPayload, message: message, message_key: "Message"
  end

  struct WAFOptimisticLockExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # WAF couldn’t save your changes because you tried to update or delete a
  # resource that has changed since you last retrieved it. Get the resource
  # again, make any changes you need to make to the new copy, and retry your
  # operation.
  class WAFOptimisticLockException < ServiceError
    json_error WAFOptimisticLockExceptionPayload, message: message, message_key: "Message"
  end

  struct WAFServiceLinkedRoleErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # WAF is not able to access the service linked role. This can be caused by
  # a previous `PutLoggingConfiguration` request, which can lock the service
  # linked role for about 20 seconds. Please try your request again. The
  # service linked role can also be locked by a previous
  # `DeleteServiceLinkedRole` request, which can lock the role for 15
  # minutes or more. If you recently made a call to
  # `DeleteServiceLinkedRole`, wait at least 15 minutes and try the request
  # again. If you receive this same exception again, you will have to wait
  # additional time until the role is unlocked.
  class WAFServiceLinkedRoleErrorException < ServiceError
    json_error WAFServiceLinkedRoleErrorExceptionPayload, message: message, message_key: "message"
  end

  struct WAFSubscriptionNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You tried to use a managed rule group that's available by subscription,
  # but you aren't subscribed to it yet.
  class WAFSubscriptionNotFoundException < ServiceError
    json_error WAFSubscriptionNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct WAFTagOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An error occurred during the tagging operation. Retry your request.
  class WAFTagOperationException < ServiceError
    json_error WAFTagOperationExceptionPayload, message: message, message_key: "Message"
  end

  struct WAFTagOperationInternalErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # WAF couldn’t perform your tagging operation because of an internal
  # error. Retry your request.
  class WAFTagOperationInternalErrorException < ServiceError
    json_error WAFTagOperationInternalErrorExceptionPayload, message: message, message_key: "Message"
  end

  struct WAFUnavailableEntityExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # WAF couldn’t retrieve a resource that you specified for this
  # operation. If you've just created a resource that you're using in this
  # operation, you might just need to wait a few minutes. It can take from a
  # few seconds to a number of minutes for changes to propagate. Verify the
  # resource specifications in your request parameters and then retry the
  # operation.
  class WAFUnavailableEntityException < ServiceError
    json_error WAFUnavailableEntityExceptionPayload, message: message, message_key: "Message"
  end

  struct WAFUnsupportedAggregateKeyTypeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The rule that you've named doesn't aggregate solely on the IP address or
  # solely on the forwarded IP address. This call is only available for
  # rate-based rules with an `AggregateKeyType` setting of `IP` or
  # `FORWARDED_IP`.
  class WAFUnsupportedAggregateKeyTypeException < ServiceError
    json_error WAFUnsupportedAggregateKeyTypeExceptionPayload, message: message, message_key: "Message"
  end

  # A web ACL defines a collection of rules to use to inspect and control
  # web requests. Each rule has a statement that defines what to look for in
  # web requests and an action that WAF applies to requests that match the
  # statement. In the web ACL, you assign a default action to take (allow,
  # block) for any request that does not match any of the rules. The rules
  # in a web ACL can be a combination of the types Rule, RuleGroup, and
  # managed rule group. You can associate a web ACL with one or more Amazon
  # Web Services resources to protect. The resource types include Amazon
  # CloudFront distribution, Amazon API Gateway REST API, Application Load
  # Balancer, Elastic Load Balancing for Envoy proxy, AppSync GraphQL API,
  # Amazon Cognito user pool, App Runner service, Amplify application,
  # Amazon Web Services Amplify Gen 3 application, Amazon Web Services
  # Verified Access instance, and Amazon Bedrock AgentCore Gateway.
  class WebACL
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the web ACL. You cannot change the name of a web ACL after
    # you create it.
    member name : ::String, "Name", required: true

    # **Required.**
    # A unique identifier for the `WebACL`. This ID is returned in the
    # responses to create and list commands. You use this ID to do things
    # like get, update, and delete a `WebACL`.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the web ACL that you want to
    # associate with the resource.
    member arn : ::String, "ARN", required: true

    # **Required.**
    # The action to perform if none of the `Rules` contained in the `WebACL`
    # match.
    member default_action : AWS::WAFV2::DefaultAction, "DefaultAction", required: true

    # **Required.**
    # Defines and enables Amazon CloudWatch metrics and web request sample
    # collection.
    member visibility_config : AWS::WAFV2::VisibilityConfig, "VisibilityConfig", required: true

    # A description of the web ACL that helps with identification.
    member description : ::String, "Description"

    # The Rule statements used to identify the web requests that you want to
    # manage. Each rule includes one top-level statement that WAF uses to
    # identify matching web requests, and parameters that govern how WAF
    # handles them.
    member rules : ::Array(AWS::WAFV2::Rule), "Rules"

    # Specifies data protection to apply to the web request data for the web
    # ACL. This is a web ACL level data protection option.
    #
    # The data protection that you configure for the web ACL alters the data
    # that's available for any other data collection activity, including
    # your WAF logging destinations, web ACL request sampling, and Amazon
    # Security Lake data collection and management. Your other option for
    # data protection is in the logging configuration, which only affects
    # logging.
    member data_protection_config : AWS::WAFV2::DataProtectionConfig, "DataProtectionConfig"

    # The web ACL capacity units (WCUs) currently being used by this web
    # ACL.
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
    member capacity : ::Int64, "Capacity", default: 0_i64

    # The first set of rules for WAF to process in the web ACL. This is
    # defined in an Firewall Manager WAF policy and contains only rule group
    # references. You can't alter these. Any rules and rule groups that you
    # define for the web ACL are prioritized after these.
    #
    # In the Firewall Manager WAF policy, the Firewall Manager administrator
    # can define a set of rule groups to run first in the web ACL and a set
    # of rule groups to run last. Within each set, the administrator
    # prioritizes the rule groups, to determine their relative processing
    # order.
    member pre_process_firewall_manager_rule_groups : ::Array(AWS::WAFV2::FirewallManagerRuleGroup), "PreProcessFirewallManagerRuleGroups"

    # The last set of rules for WAF to process in the web ACL. This is
    # defined in an Firewall Manager WAF policy and contains only rule group
    # references. You can't alter these. Any rules and rule groups that you
    # define for the web ACL are prioritized before these.
    #
    # In the Firewall Manager WAF policy, the Firewall Manager administrator
    # can define a set of rule groups to run first in the web ACL and a set
    # of rule groups to run last. Within each set, the administrator
    # prioritizes the rule groups, to determine their relative processing
    # order.
    member post_process_firewall_manager_rule_groups : ::Array(AWS::WAFV2::FirewallManagerRuleGroup), "PostProcessFirewallManagerRuleGroups"

    # Indicates whether this web ACL was created by Firewall Manager and is
    # being managed by Firewall Manager. If true, then only Firewall Manager
    # can delete the web ACL or any Firewall Manager rule groups in the web
    # ACL. See also the properties `RetrofittedByFirewallManager`,
    # `PreProcessFirewallManagerRuleGroups`, and
    # `PostProcessFirewallManagerRuleGroups`.
    member managed_by_firewall_manager : ::Bool, "ManagedByFirewallManager", default: false

    # The label namespace prefix for this web ACL. All labels added by rules
    # in this web ACL have this prefix.
    #
    # - The syntax for the label namespace prefix for a web ACL is the
    #   following: `awswaf::webacl::`
    # - When a rule with a label matches a web request, WAF adds the fully
    #   qualified label to the request. A fully qualified label is made up
    #   of the label namespace from the rule group or web ACL where the rule
    #   is defined and the label from the rule, separated by a colon: `:`
    member label_namespace : ::String, "LabelNamespace"

    # A map of custom response keys and content bodies. When you create a
    # rule with a block action, you can send a custom response to the web
    # request. You define these for the web ACL, and then use them in the
    # rules and default actions that you define in the web ACL.
    #
    # For information about customizing web requests and responses, see
    # [Customizing web requests and responses in
    # WAF](https://docs.aws.amazon.com/waf/latest/developerguide/waf-custom-request-response.html)
    # in the *WAF Developer Guide*.
    #
    # For information about the limits on count and size for custom request
    # and response settings, see [WAF
    # quotas](https://docs.aws.amazon.com/waf/latest/developerguide/limits.html)
    # in the *WAF Developer Guide*.
    member custom_response_bodies : ::Hash(::String, AWS::WAFV2::CustomResponseBody), "CustomResponseBodies"

    # Specifies how WAF should handle `CAPTCHA` evaluations for rules that
    # don't have their own `CaptchaConfig` settings. If you don't specify
    # this, WAF uses its default settings for `CaptchaConfig`.
    member captcha_config : AWS::WAFV2::CaptchaConfig, "CaptchaConfig"

    # Specifies how WAF should handle challenge evaluations for rules that
    # don't have their own `ChallengeConfig` settings. If you don't specify
    # this, WAF uses its default settings for `ChallengeConfig`.
    member challenge_config : AWS::WAFV2::ChallengeConfig, "ChallengeConfig"

    # Specifies the domains that WAF should accept in a web request token.
    # This enables the use of tokens across multiple protected websites.
    # When WAF provides a token, it uses the domain of the Amazon Web
    # Services resource that the web ACL is protecting. If you don't specify
    # a list of token domains, WAF accepts tokens only for the domain of the
    # protected resource. With a token domain list, WAF accepts the
    # resource's host domain plus all domains in the token domain list,
    # including their prefixed subdomains.
    member token_domains : ::Array(::String), "TokenDomains"

    # Specifies custom configurations for the associations between the web
    # ACL and protected resources.
    #
    # Use this to customize the maximum size of the request body that your
    # protected resources forward to WAF for inspection. You can customize
    # this setting for Application Load Balancer, CloudFront, API Gateway,
    # Amazon Cognito, App Runner, Verified Access, or Elastic Load Balancing
    # for Envoy resources. The default setting is 8 KB (8,192 bytes) for
    # Application Load Balancer and 16 KB (16,384 bytes) for the other
    # resource types.
    #
    # **Note:**
    #
    # You are charged additional fees when your protected resources forward
    # body sizes that are larger than the default. For more information, see
    # [WAF Pricing](http://aws.amazon.com/waf/pricing/).
    #
    # For AppSync, the limit is fixed at 8 KB (8,192 bytes).
    #
    # You can also use this to have your CloudFront distributions insert the
    # WAF challenge JavaScript SDK into the HTML responses that they return.
    # For more information, see the `ChallengeJavascriptSdkInjection`
    # setting.
    member association_config : AWS::WAFV2::AssociationConfig, "AssociationConfig"

    # Indicates whether this web ACL was created by a customer account and
    # then retrofitted by Firewall Manager. If true, then the web ACL is
    # currently being managed by a Firewall Manager WAF policy, and only
    # Firewall Manager can manage any Firewall Manager rule groups in the
    # web ACL. See also the properties `ManagedByFirewallManager`,
    # `PreProcessFirewallManagerRuleGroups`, and
    # `PostProcessFirewallManagerRuleGroups`.
    member retrofitted_by_firewall_manager : ::Bool, "RetrofittedByFirewallManager", default: false

    # Configures the level of DDoS protection that applies to web ACLs
    # associated with Application Load Balancers.
    member on_source_d_do_s_protection_config : AWS::WAFV2::OnSourceDDoSProtectionConfig, "OnSourceDDoSProtectionConfig"

    # Returns a list of `ApplicationAttribute`s.
    member application_config : AWS::WAFV2::ApplicationConfig, "ApplicationConfig"

    # The monetization configuration for the web ACL. Required when any rule
    # in the web ACL uses the `Monetize` action. Specifies the payment
    # settlement options and currency mode for AI bot monetization.
    member monetization_config : AWS::WAFV2::MonetizationConfig, "MonetizationConfig"

    # The security analytics configuration for the web ACL. For more
    # information, see AnalyticsConfig.
    member analytics_config : AWS::WAFV2::AnalyticsConfig, "AnalyticsConfig"

    define_shape_methods
  end

  # High-level information about a WebACL, returned by operations like
  # create and list. This provides information like the ID, that you can use
  # to retrieve and manage a `WebACL`, and the ARN, that you provide to
  # operations like AssociateWebACL.
  class WebACLSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the web ACL. You cannot change the name of a web ACL after
    # you create it.
    member name : ::String, "Name"

    # The unique identifier for the web ACL. This ID is returned in the
    # responses to create and list commands. You provide it to operations
    # like update and delete.
    member id : ::String, "Id"

    # A description of the web ACL that helps with identification.
    member description : ::String, "Description"

    # A token used for optimistic locking. WAF returns a token to your `get`
    # and `list` requests, to mark the state of the entity at the time of
    # the request. To make changes to the entity associated with the token,
    # you provide the token to operations like `update` and `delete`. WAF
    # uses the token to ensure that no changes have been made to the entity
    # since you last retrieved it. If a change has been made, the update
    # fails with a `WAFOptimisticLockException`. If this happens, perform
    # another `get`, and use the new token returned by that operation.
    member lock_token : ::String, "LockToken"

    # The Amazon Resource Name (ARN) of the entity.
    member arn : ::String, "ARN"

    define_shape_methods
  end

  # A rule statement that inspects for cross-site scripting (XSS) attacks.
  # In XSS attacks, the attacker uses vulnerabilities in a benign website as
  # a vehicle to inject malicious client-site scripts into other legitimate
  # web browsers.
  class XssMatchStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The part of the web request that you want WAF to inspect.
    member field_to_match : AWS::WAFV2::FieldToMatch, "FieldToMatch", required: true

    # **Required.**
    # Text transformations eliminate some of the unusual formatting that
    # attackers use in web requests in an effort to bypass detection. Text
    # transformations are used in rule match statements, to transform the
    # `FieldToMatch` request component before inspecting it, and they're
    # used in rate-based rule statements, to transform request components
    # before using them as custom aggregation keys. If you specify one or
    # more transformations to apply, WAF performs all transformations on the
    # specified content, starting from the lowest priority setting, and then
    # uses the transformed component contents.
    member text_transformations : ::Array(AWS::WAFV2::TextTransformation), "TextTransformations", required: true

    # Pre-parse text transformations normalize the raw query string before
    # WAF parses it into individual query arguments. They are applied before
    # the standard text transformations. Pre-parse text transformations are
    # only supported when `FieldToMatch` is `SingleQueryArgument` or
    # `AllQueryArguments`. You can specify up to 10 pre-parse text
    # transformations per rule statement.
    member pre_parse_text_transformations : ::Array(AWS::WAFV2::PreParseTextTransformation), "PreParseTextTransformations"

    define_shape_methods
  end
end
