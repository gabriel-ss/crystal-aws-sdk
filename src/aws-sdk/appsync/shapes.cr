require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::AppSync
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have access to perform this operation on this resource.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Describes an additional authentication provider.
  class AdditionalAuthenticationProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The authentication type: API key, Identity and Access Management
    # (IAM), OpenID Connect (OIDC), Amazon Cognito user pools, or Lambda.
    member authentication_type : (AWS::AppSync::AuthenticationType | ::String), "authenticationType", converter: AWS::AppSync::Converters::AuthenticationType

    # The OIDC configuration.
    member open_id_connect_config : AWS::AppSync::OpenIDConnectConfig, "openIDConnectConfig"

    # The Amazon Cognito user pool configuration.
    member user_pool_config : AWS::AppSync::CognitoUserPoolConfig, "userPoolConfig"

    # Configuration for Lambda function authorization.
    member lambda_authorizer_config : AWS::AppSync::LambdaAuthorizerConfig, "lambdaAuthorizerConfig"

    define_shape_methods
  end

  # Describes an AppSync API. You can use `Api` for an AppSync API with your
  # preferred configuration, such as an Event API that provides real-time
  # message publishing and message subscriptions over WebSockets.
  class Api
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `Api` ID.
    member api_id : ::String, "apiId"

    # The name of the `Api`.
    member name : ::String, "name"

    # The owner contact information for the `Api`
    member owner_contact : ::String, "ownerContact"

    member tags : ::Hash(::String, ::String), "tags"

    # The DNS records for the API. This will include an HTTP and a real-time
    # endpoint.
    member dns : ::Hash(::String, ::String), "dns"

    # The Amazon Resource Name (ARN) for the `Api`.
    member api_arn : ::String, "apiArn"

    # The date and time that the `Api` was created.
    member created : ::Time, "created", converter: AWS::JSON::EpochSecondsConverter

    # A flag indicating whether to use X-Ray tracing for this `Api`.
    member xray_enabled : ::Bool, "xrayEnabled", default: false

    # The Amazon Resource Name (ARN) of the WAF web access control list (web
    # ACL) associated with this `Api`, if one exists.
    member waf_web_acl_arn : ::String, "wafWebAclArn"

    # The Event API configuration. This includes the default authorization
    # configuration for connecting, publishing, and subscribing to an Event
    # API.
    member event_config : AWS::AppSync::EventConfig, "eventConfig"

    define_shape_methods
  end

  # Describes an `ApiAssociation` object.
  class ApiAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The domain name.
    member domain_name : ::String, "domainName"

    # The API ID.
    member api_id : ::String, "apiId"

    # Identifies the status of an association.
    #
    # - **PROCESSING**: The API association is being created. You cannot
    #   modify association requests during processing.
    # - **SUCCESS**: The API association was successful. You can modify
    #   associations after success.
    # - **FAILED**: The API association has failed. You can modify
    #   associations after failure.
    member association_status : (AWS::AppSync::AssociationStatus | ::String), "associationStatus", converter: AWS::AppSync::Converters::AssociationStatus

    # Details about the last deployment status.
    member deployment_detail : ::String, "deploymentDetail"

    define_shape_methods
  end

  # The `ApiCache` object.
  class ApiCache
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # TTL in seconds for cache entries.
    #
    # Valid values are 1–3,600 seconds.
    member ttl : ::Int64, "ttl", default: 0_i64

    # Caching behavior.
    #
    # - **FULL_REQUEST_CACHING**: All requests from the same user are
    #   cached. Individual resolvers are automatically cached. All API calls
    #   will try to return responses from the cache.
    # - **PER_RESOLVER_CACHING**: Individual resolvers that you specify are
    #   cached.
    # - **OPERATION_LEVEL_CACHING**: Full requests are cached together and
    #   returned without executing resolvers.
    member api_caching_behavior : (AWS::AppSync::ApiCachingBehavior | ::String), "apiCachingBehavior", converter: AWS::AppSync::Converters::ApiCachingBehavior

    # Transit encryption flag when connecting to cache. You cannot update
    # this setting after creation.
    member transit_encryption_enabled : ::Bool, "transitEncryptionEnabled", default: false

    # At-rest encryption flag for cache. You cannot update this setting
    # after creation.
    member at_rest_encryption_enabled : ::Bool, "atRestEncryptionEnabled", default: false

    # The cache instance type. Valid values are
    #
    # - `SMALL`
    # - `MEDIUM`
    # - `LARGE`
    # - `XLARGE`
    # - `LARGE_2X`
    # - `LARGE_4X`
    # - `LARGE_8X` (not available in all regions)
    # - `LARGE_12X`
    #
    # Historically, instance types were identified by an EC2-style value. As
    # of July 2020, this is deprecated, and the generic identifiers above
    # should be used.
    #
    # The following legacy instance types are available, but their use is
    # discouraged:
    #
    # - **T2_SMALL**: A t2.small instance type.
    # - **T2_MEDIUM**: A t2.medium instance type.
    # - **R4_LARGE**: A r4.large instance type.
    # - **R4_XLARGE**: A r4.xlarge instance type.
    # - **R4_2XLARGE**: A r4.2xlarge instance type.
    # - **R4_4XLARGE**: A r4.4xlarge instance type.
    # - **R4_8XLARGE**: A r4.8xlarge instance type.
    member type_ : (AWS::AppSync::ApiCacheType | ::String), "type", converter: AWS::AppSync::Converters::ApiCacheType

    # The cache instance status.
    #
    # - **AVAILABLE**: The instance is available for use.
    # - **CREATING**: The instance is currently creating.
    # - **DELETING**: The instance is currently deleting.
    # - **MODIFYING**: The instance is currently modifying.
    # - **FAILED**: The instance has failed creation.
    member status : (AWS::AppSync::ApiCacheStatus | ::String), "status", converter: AWS::AppSync::Converters::ApiCacheStatus

    # Controls how cache health metrics will be emitted to CloudWatch. Cache
    # health metrics include:
    #
    # - NetworkBandwidthOutAllowanceExceeded: The network packets dropped
    #   because the throughput exceeded the aggregated bandwidth limit. This
    #   is useful for diagnosing bottlenecks in a cache configuration.
    # - EngineCPUUtilization: The CPU utilization (percentage) allocated to
    #   the Redis process. This is useful for diagnosing bottlenecks in a
    #   cache configuration.
    #
    # Metrics will be recorded by API ID. You can set the value to `ENABLED`
    # or `DISABLED`.
    member health_metrics_config : (AWS::AppSync::CacheHealthMetricsConfig | ::String), "healthMetricsConfig", converter: AWS::AppSync::Converters::CacheHealthMetricsConfig

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppSync::ApiCacheStatus, ApiCacheStatus,
    {Available, "AVAILABLE", ""},
    {Creating, "CREATING", ""},
    {Deleting, "DELETING", ""},
    {Modifying, "MODIFYING", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppSync::ApiCacheType, ApiCacheType,
    {T2Small, "T2_SMALL", ""},
    {T2Medium, "T2_MEDIUM", ""},
    {R4Large, "R4_LARGE", ""},
    {R4Xlarge, "R4_XLARGE", ""},
    {R42Xlarge, "R4_2XLARGE", ""},
    {R44Xlarge, "R4_4XLARGE", ""},
    {R48Xlarge, "R4_8XLARGE", ""},
    {Small, "SMALL", ""},
    {Medium, "MEDIUM", ""},
    {Large, "LARGE", ""},
    {Xlarge, "XLARGE", ""},
    {Large2X, "LARGE_2X", ""},
    {Large4X, "LARGE_4X", ""},
    {Large8X, "LARGE_8X", ""},
    {Large12X, "LARGE_12X", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppSync::ApiCachingBehavior, ApiCachingBehavior,
    {FullRequestCaching, "FULL_REQUEST_CACHING", ""},
    {PerResolverCaching, "PER_RESOLVER_CACHING", ""},
    {OperationLevelCaching, "OPERATION_LEVEL_CACHING", ""},
  )

  # Describes an API key.
  #
  # Customers invoke AppSync GraphQL API operations with API keys as an
  # identity mechanism. There are two key versions:
  #
  # **da1**: We introduced this version at launch in November 2017. These
  # keys always expire after 7 days. Amazon DynamoDB TTL manages key
  # expiration. These keys ceased to be valid after February 21, 2018, and
  # they should no longer be used.
  #
  # - `ListApiKeys` returns the expiration time in milliseconds.
  # - `CreateApiKey` returns the expiration time in milliseconds.
  # - `UpdateApiKey` is not available for this key version.
  # - `DeleteApiKey` deletes the item from the table.
  # - Expiration is stored in DynamoDB as milliseconds. This results in a
  #   bug where keys are not automatically deleted because DynamoDB expects
  #   the TTL to be stored in seconds. As a one-time action, we deleted
  #   these keys from the table on February 21, 2018.
  #
  # **da2**: We introduced this version in February 2018 when AppSync added
  # support to extend key expiration.
  #
  # - `ListApiKeys` returns the expiration time and deletion time in
  #   seconds.
  # - `CreateApiKey` returns the expiration time and deletion time in
  #   seconds and accepts a user-provided expiration time in seconds.
  # - `UpdateApiKey` returns the expiration time and and deletion time in
  #   seconds and accepts a user-provided expiration time in seconds.
  #   Expired API keys are kept for 60 days after the expiration time. You
  #   can update the key expiration time as long as the key isn't deleted.
  # - `DeleteApiKey` deletes the item from the table.
  # - Expiration is stored in DynamoDB as seconds. After the expiration
  #   time, using the key to authenticate will fail. However, you can
  #   reinstate the key before deletion.
  # - Deletion is stored in DynamoDB as seconds. The key is deleted after
  #   deletion time.
  class ApiKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The API key ID.
    member id : ::String, "id"

    # A description of the purpose of the API key.
    member description : ::String, "description"

    # The time after which the API key expires. The date is represented as
    # seconds since the epoch, rounded down to the nearest hour.
    member expires : ::Int64, "expires", default: 0_i64

    # The time after which the API key is deleted. The date is represented
    # as seconds since the epoch, rounded down to the nearest hour.
    member deletes : ::Int64, "deletes", default: 0_i64

    define_shape_methods
  end

  struct ApiKeyLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The API key exceeded a limit. Try your request again.
  class ApiKeyLimitExceededException < ServiceError
    json_error ApiKeyLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  struct ApiKeyValidityOutOfBoundsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The API key expiration must be set to a value between 1 and 365 days
  # from creation (for `CreateApiKey`) or from update (for `UpdateApiKey`).
  class ApiKeyValidityOutOfBoundsException < ServiceError
    json_error ApiKeyValidityOutOfBoundsExceptionPayload, message: message, message_key: "message"
  end

  struct ApiLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The GraphQL API exceeded a limit. Try your request again.
  class ApiLimitExceededException < ServiceError
    json_error ApiLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  # Describes a runtime used by an Amazon Web Services AppSync pipeline
  # resolver or Amazon Web Services AppSync function. Specifies the name and
  # version of the runtime to use. Note that if a runtime is specified, code
  # must also be specified.
  class AppSyncRuntime
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `name` of the runtime to use. Currently, the only allowed value is
    # `APPSYNC_JS`.
    member name : (AWS::AppSync::RuntimeName | ::String), "name", converter: AWS::AppSync::Converters::RuntimeName, required: true

    # **Required.**
    # The `version` of the runtime to use. Currently, the only allowed
    # version is `1.0.0`.
    member runtime_version : ::String, "runtimeVersion", required: true

    define_shape_methods
  end

  class AssociateApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain name.
    member domain_name : ::String, "domainName", ignore_serialize: true, required: true, http: {location: :label, wire: "domainName"}

    # **Required.**
    # The API ID. Private APIs can not be associated with custom domains.
    member api_id : ::String, "apiId", required: true

    define_shape_methods
  end

  class AssociateApiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ApiAssociation` object.
    member api_association : AWS::AppSync::ApiAssociation, "apiAssociation"

    define_shape_methods
  end

  class AssociateMergedGraphqlApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the AppSync Source API. This is generated by the
    # AppSync service. In most cases, source APIs (especially in your
    # account) only require the API ID value or ARN of the source API.
    # However, source APIs from other accounts (cross-account use cases)
    # strictly require the full resource ARN of the source API.
    member source_api_identifier : ::String, "sourceApiIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "sourceApiIdentifier"}

    # **Required.**
    # The identifier of the AppSync Merged API. This is generated by the
    # AppSync service. In most cases, Merged APIs (especially in your
    # account) only require the API ID value or ARN of the merged API.
    # However, Merged APIs in other accounts (cross-account use cases)
    # strictly require the full resource ARN of the merged API.
    member merged_api_identifier : ::String, "mergedApiIdentifier", required: true

    # The description field.
    member description : ::String, "description"

    # The `SourceApiAssociationConfig` object data.
    member source_api_association_config : AWS::AppSync::SourceApiAssociationConfig, "sourceApiAssociationConfig"

    define_shape_methods
  end

  class AssociateMergedGraphqlApiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `SourceApiAssociation` object data.
    member source_api_association : AWS::AppSync::SourceApiAssociation, "sourceApiAssociation"

    define_shape_methods
  end

  class AssociateSourceGraphqlApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the AppSync Merged API. This is generated by the
    # AppSync service. In most cases, Merged APIs (especially in your
    # account) only require the API ID value or ARN of the merged API.
    # However, Merged APIs in other accounts (cross-account use cases)
    # strictly require the full resource ARN of the merged API.
    member merged_api_identifier : ::String, "mergedApiIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "mergedApiIdentifier"}

    # **Required.**
    # The identifier of the AppSync Source API. This is generated by the
    # AppSync service. In most cases, source APIs (especially in your
    # account) only require the API ID value or ARN of the source API.
    # However, source APIs from other accounts (cross-account use cases)
    # strictly require the full resource ARN of the source API.
    member source_api_identifier : ::String, "sourceApiIdentifier", required: true

    # The description field.
    member description : ::String, "description"

    # The `SourceApiAssociationConfig` object data.
    member source_api_association_config : AWS::AppSync::SourceApiAssociationConfig, "sourceApiAssociationConfig"

    define_shape_methods
  end

  class AssociateSourceGraphqlApiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `SourceApiAssociation` object data.
    member source_api_association : AWS::AppSync::SourceApiAssociation, "sourceApiAssociation"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppSync::AssociationStatus, AssociationStatus,
    {Processing, "PROCESSING", ""},
    {Failed, "FAILED", ""},
    {Success, "SUCCESS", ""},
  )

  # Describes an authorization configuration. Use `AuthMode` to specify the
  # publishing and subscription authorization configuration for an Event
  # API.
  class AuthMode
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The authorization type.
    member auth_type : (AWS::AppSync::AuthenticationType | ::String), "authType", converter: AWS::AppSync::Converters::AuthenticationType, required: true

    define_shape_methods
  end

  # Describes an authorization provider.
  class AuthProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The authorization type.
    member auth_type : (AWS::AppSync::AuthenticationType | ::String), "authType", converter: AWS::AppSync::Converters::AuthenticationType, required: true

    # Describes an Amazon Cognito user pool configuration.
    member cognito_config : AWS::AppSync::CognitoConfig, "cognitoConfig"

    member open_id_connect_config : AWS::AppSync::OpenIDConnectConfig, "openIDConnectConfig"

    member lambda_authorizer_config : AWS::AppSync::LambdaAuthorizerConfig, "lambdaAuthorizerConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppSync::AuthenticationType, AuthenticationType,
    {ApiKey, "API_KEY", ""},
    {AwsIam, "AWS_IAM", ""},
    {AmazonCognitoUserPools, "AMAZON_COGNITO_USER_POOLS", ""},
    {OpenidConnect, "OPENID_CONNECT", ""},
    {AwsLambda, "AWS_LAMBDA", ""},
  )

  # The authorization configuration in case the HTTP endpoint requires
  # authorization.
  class AuthorizationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The authorization type that the HTTP endpoint requires.
    #
    # - **AWS_IAM**: The authorization type is Signature Version 4 (SigV4).
    member authorization_type : (AWS::AppSync::AuthorizationType | ::String), "authorizationType", converter: AWS::AppSync::Converters::AuthorizationType, required: true

    # The Identity and Access Management (IAM) settings.
    member aws_iam_config : AWS::AppSync::AwsIamConfig, "awsIamConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppSync::AuthorizationType, AuthorizationType,
    {AwsIam, "AWS_IAM", ""},
  )

  # The Identity and Access Management (IAM) configuration.
  class AwsIamConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The signing Amazon Web Services Region for IAM authorization.
    member signing_region : ::String, "signingRegion"

    # The signing service name for IAM authorization.
    member signing_service_name : ::String, "signingServiceName"

    define_shape_methods
  end

  # Provides further details for the reason behind the bad request. For
  # reason type `CODE_ERROR`, the detail will contain a list of code errors.
  class BadRequestDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains the list of errors in the request.
    member code_errors : ::Array(AWS::AppSync::CodeError), "codeErrors"

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member reason : (AWS::AppSync::BadRequestReason | ::String), "reason", converter: AWS::AppSync::Converters::BadRequestReason

    member detail : AWS::AppSync::BadRequestDetail, "detail"

    define_shape_methods
  end

  # The request is not well formed. For example, a value is invalid or a
  # required field is missing. Check the field values, and then try again.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  # Provides context for the cause of the bad request. The only supported
  # value is `CODE_ERROR`.
  ::AWS::Core.define_aws_enum(::AWS::AppSync::BadRequestReason, BadRequestReason,
    {CodeError, "CODE_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppSync::CacheHealthMetricsConfig, CacheHealthMetricsConfig,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The caching configuration for a resolver that has caching activated.
  class CachingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The TTL in seconds for a resolver that has caching activated.
    #
    # Valid values are 1–3,600 seconds.
    member ttl : ::Int64, "ttl", default: 0_i64, required: true

    # The caching keys for a resolver that has caching activated.
    #
    # Valid values are entries from the `$context.arguments`,
    # `$context.source`, and `$context.identity` maps.
    member caching_keys : ::Array(::String), "cachingKeys"

    define_shape_methods
  end

  # Describes a channel namespace associated with an `Api`. The
  # `ChannelNamespace` contains the definitions for code handlers for the
  # `Api`.
  class ChannelNamespace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `Api` ID.
    member api_id : ::String, "apiId"

    # The name of the channel namespace. This name must be unique within the
    # `Api`.
    member name : ::String, "name"

    # The authorization mode to use for subscribing to messages on the
    # channel namespace. This configuration overrides the default
    # `Api`authorization configuration.
    member subscribe_auth_modes : ::Array(AWS::AppSync::AuthMode), "subscribeAuthModes"

    # The authorization mode to use for publishing messages on the channel
    # namespace. This configuration overrides the default `Api`authorization
    # configuration.
    member publish_auth_modes : ::Array(AWS::AppSync::AuthMode), "publishAuthModes"

    # The event handler functions that run custom business logic to process
    # published events and subscribe requests.
    member code_handlers : ::String, "codeHandlers"

    member tags : ::Hash(::String, ::String), "tags"

    # The Amazon Resource Name (ARN) for the `ChannelNamespace`.
    member channel_namespace_arn : ::String, "channelNamespaceArn"

    # The date and time that the `ChannelNamespace` was created.
    member created : ::Time, "created", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the `ChannelNamespace` was last changed.
    member last_modified : ::Time, "lastModified", converter: AWS::JSON::EpochSecondsConverter

    # The configuration for the `OnPublish` and `OnSubscribe` handlers.
    member handler_configs : AWS::AppSync::HandlerConfigs, "handlerConfigs"

    define_shape_methods
  end

  # Describes an AppSync error.
  class CodeError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of code error.
    #
    # Examples include, but aren't limited to: `LINT_ERROR`, `PARSER_ERROR`.
    member error_type : ::String, "errorType"

    # A user presentable error.
    #
    # Examples include, but aren't limited to: `Parsing error: Unterminated
    # string literal`.
    member value : ::String, "value"

    # The line, column, and span location of the error in the code.
    member location : AWS::AppSync::CodeErrorLocation, "location"

    define_shape_methods
  end

  # Describes the location of the error in a code sample.
  class CodeErrorLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The line number in the code. Defaults to `0` if unknown.
    member line : ::Int32, "line", default: 0

    # The column number in the code. Defaults to `0` if unknown.
    member column : ::Int32, "column", default: 0

    # The span/length of the error. Defaults to `-1` if unknown.
    member span : ::Int32, "span", default: 0

    define_shape_methods
  end

  # Describes an Amazon Cognito configuration.
  class CognitoConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The user pool ID.
    member user_pool_id : ::String, "userPoolId", required: true

    # **Required.**
    # The Amazon Web Services Region in which the user pool was created.
    member aws_region : ::String, "awsRegion", required: true

    # A regular expression for validating the incoming Amazon Cognito user
    # pool app client ID. If this value isn't set, no filtering is applied.
    member app_id_client_regex : ::String, "appIdClientRegex"

    define_shape_methods
  end

  # Describes an Amazon Cognito user pool configuration.
  class CognitoUserPoolConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The user pool ID.
    member user_pool_id : ::String, "userPoolId", required: true

    # **Required.**
    # The Amazon Web Services Region in which the user pool was created.
    member aws_region : ::String, "awsRegion", required: true

    # A regular expression for validating the incoming Amazon Cognito user
    # pool app client ID. If this value isn't set, no filtering is applied.
    member app_id_client_regex : ::String, "appIdClientRegex"

    define_shape_methods
  end

  struct ConcurrentModificationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Another modification is in progress at this time and it must complete
  # before you can make your change.
  class ConcurrentModificationException < ServiceError
    json_error ConcurrentModificationExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AppSync::ConflictDetectionType, ConflictDetectionType,
    {Version, "VERSION", ""},
    {None, "NONE", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # A conflict with a previous successful update is detected. This typically
  # occurs when the previous update did not have time to propagate before
  # the next update was made. A retry (with appropriate backoff logic) is
  # the recommended response to this exception.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AppSync::ConflictHandlerType, ConflictHandlerType,
    {OptimisticConcurrency, "OPTIMISTIC_CONCURRENCY", ""},
    {Lambda, "LAMBDA", ""},
    {Automerge, "AUTOMERGE", ""},
    {None, "NONE", ""},
  )

  # Represents the input of a `CreateApiCache` operation.
  class CreateApiCacheRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The GraphQL API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # TTL in seconds for cache entries.
    #
    # Valid values are 1–3,600 seconds.
    member ttl : ::Int64, "ttl", required: true

    # **Deprecated since 5/15/2025.** transitEncryptionEnabled attribute is
    # deprecated. Encryption in transit is always enabled.
    #
    # Transit encryption flag when connecting to cache. You cannot update
    # this setting after creation.
    member transit_encryption_enabled : ::Bool, "transitEncryptionEnabled"

    # **Deprecated since 5/15/2025.** atRestEncryptionEnabled attribute is
    # deprecated. Encryption at rest is always enabled.
    #
    # At-rest encryption flag for cache. You cannot update this setting
    # after creation.
    member at_rest_encryption_enabled : ::Bool, "atRestEncryptionEnabled"

    # **Required.**
    # Caching behavior.
    #
    # - **FULL_REQUEST_CACHING**: All requests from the same user are
    #   cached. Individual resolvers are automatically cached. All API calls
    #   will try to return responses from the cache.
    # - **PER_RESOLVER_CACHING**: Individual resolvers that you specify are
    #   cached.
    # - **OPERATION_LEVEL_CACHING**: Full requests are cached together and
    #   returned without executing resolvers.
    member api_caching_behavior : (AWS::AppSync::ApiCachingBehavior | ::String), "apiCachingBehavior", converter: AWS::AppSync::Converters::ApiCachingBehavior, required: true

    # **Required.**
    # The cache instance type. Valid values are
    #
    # - `SMALL`
    # - `MEDIUM`
    # - `LARGE`
    # - `XLARGE`
    # - `LARGE_2X`
    # - `LARGE_4X`
    # - `LARGE_8X` (not available in all regions)
    # - `LARGE_12X`
    #
    # Historically, instance types were identified by an EC2-style value. As
    # of July 2020, this is deprecated, and the generic identifiers above
    # should be used.
    #
    # The following legacy instance types are available, but their use is
    # discouraged:
    #
    # - **T2_SMALL**: A t2.small instance type.
    # - **T2_MEDIUM**: A t2.medium instance type.
    # - **R4_LARGE**: A r4.large instance type.
    # - **R4_XLARGE**: A r4.xlarge instance type.
    # - **R4_2XLARGE**: A r4.2xlarge instance type.
    # - **R4_4XLARGE**: A r4.4xlarge instance type.
    # - **R4_8XLARGE**: A r4.8xlarge instance type.
    member type_ : (AWS::AppSync::ApiCacheType | ::String), "type", converter: AWS::AppSync::Converters::ApiCacheType, required: true

    # Controls how cache health metrics will be emitted to CloudWatch. Cache
    # health metrics include:
    #
    # - NetworkBandwidthOutAllowanceExceeded: The network packets dropped
    #   because the throughput exceeded the aggregated bandwidth limit. This
    #   is useful for diagnosing bottlenecks in a cache configuration.
    # - EngineCPUUtilization: The CPU utilization (percentage) allocated to
    #   the Redis process. This is useful for diagnosing bottlenecks in a
    #   cache configuration.
    #
    # Metrics will be recorded by API ID. You can set the value to `ENABLED`
    # or `DISABLED`.
    member health_metrics_config : (AWS::AppSync::CacheHealthMetricsConfig | ::String), "healthMetricsConfig", converter: AWS::AppSync::Converters::CacheHealthMetricsConfig

    define_shape_methods
  end

  # Represents the output of a `CreateApiCache` operation.
  class CreateApiCacheResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ApiCache` object.
    member api_cache : AWS::AppSync::ApiCache, "apiCache"

    define_shape_methods
  end

  class CreateApiKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID for your GraphQL API.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # A description of the purpose of the API key.
    member description : ::String, "description"

    # From the creation time, the time after which the API key expires. The
    # date is represented as seconds since the epoch, rounded down to the
    # nearest hour. The default value for this parameter is 7 days from
    # creation time. For more information, see .
    member expires : ::Int64, "expires"

    define_shape_methods
  end

  class CreateApiKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The API key.
    member api_key : AWS::AppSync::ApiKey, "apiKey"

    define_shape_methods
  end

  class CreateApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name for the `Api`.
    member name : ::String, "name", required: true

    # The owner contact information for the `Api`.
    member owner_contact : ::String, "ownerContact"

    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    # The Event API configuration. This includes the default authorization
    # configuration for connecting, publishing, and subscribing to an Event
    # API.
    member event_config : AWS::AppSync::EventConfig, "eventConfig", required: true

    define_shape_methods
  end

  class CreateApiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `Api` object.
    member api : AWS::AppSync::Api, "api"

    define_shape_methods
  end

  class CreateChannelNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `Api` ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The name of the `ChannelNamespace`. This name must be unique within
    # the `Api`
    member name : ::String, "name", required: true

    # The authorization mode to use for subscribing to messages on the
    # channel namespace. This configuration overrides the default `Api`
    # authorization configuration.
    member subscribe_auth_modes : ::Array(AWS::AppSync::AuthMode), "subscribeAuthModes"

    # The authorization mode to use for publishing messages on the channel
    # namespace. This configuration overrides the default `Api`
    # authorization configuration.
    member publish_auth_modes : ::Array(AWS::AppSync::AuthMode), "publishAuthModes"

    # The event handler functions that run custom business logic to process
    # published events and subscribe requests.
    member code_handlers : ::String, "codeHandlers"

    member tags : ::Hash(::String, ::String), "tags"

    # The configuration for the `OnPublish` and `OnSubscribe` handlers.
    member handler_configs : AWS::AppSync::HandlerConfigs, "handlerConfigs"

    define_shape_methods
  end

  class CreateChannelNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChannelNamespace` object.
    member channel_namespace : AWS::AppSync::ChannelNamespace, "channelNamespace"

    define_shape_methods
  end

  class CreateDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID for the GraphQL API for the `DataSource`.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # A user-supplied name for the `DataSource`.
    member name : ::String, "name", required: true

    # A description of the `DataSource`.
    member description : ::String, "description"

    # **Required.**
    # The type of the `DataSource`.
    member type_ : (AWS::AppSync::DataSourceType | ::String), "type", converter: AWS::AppSync::Converters::DataSourceType, required: true

    # The Identity and Access Management (IAM) service role Amazon Resource
    # Name (ARN) for the data source. The system assumes this role when
    # accessing the data source.
    member service_role_arn : ::String, "serviceRoleArn"

    # Amazon DynamoDB settings.
    member dynamodb_config : AWS::AppSync::DynamodbDataSourceConfig, "dynamodbConfig"

    # Lambda settings.
    member lambda_config : AWS::AppSync::LambdaDataSourceConfig, "lambdaConfig"

    # Amazon OpenSearch Service settings.
    #
    # As of September 2021, Amazon Elasticsearch service is Amazon
    # OpenSearch Service. This configuration is deprecated. For new data
    # sources, use CreateDataSourceRequest$openSearchServiceConfig to create
    # an OpenSearch data source.
    member elasticsearch_config : AWS::AppSync::ElasticsearchDataSourceConfig, "elasticsearchConfig"

    # Amazon OpenSearch Service settings.
    member open_search_service_config : AWS::AppSync::OpenSearchServiceDataSourceConfig, "openSearchServiceConfig"

    # HTTP endpoint settings.
    member http_config : AWS::AppSync::HttpDataSourceConfig, "httpConfig"

    # Relational database settings.
    member relational_database_config : AWS::AppSync::RelationalDatabaseDataSourceConfig, "relationalDatabaseConfig"

    # Amazon EventBridge settings.
    member event_bridge_config : AWS::AppSync::EventBridgeDataSourceConfig, "eventBridgeConfig"

    # Enables or disables enhanced data source metrics for specified data
    # sources. Note that `metricsConfig` won't be used unless the
    # `dataSourceLevelMetricsBehavior` value is set to
    # `PER_DATA_SOURCE_METRICS`. If the `dataSourceLevelMetricsBehavior` is
    # set to `FULL_REQUEST_DATA_SOURCE_METRICS` instead, `metricsConfig`
    # will be ignored. However, you can still set its value.
    #
    # `metricsConfig` can be `ENABLED` or `DISABLED`.
    member metrics_config : (AWS::AppSync::DataSourceLevelMetricsConfig | ::String), "metricsConfig", converter: AWS::AppSync::Converters::DataSourceLevelMetricsConfig

    define_shape_methods
  end

  class CreateDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `DataSource` object.
    member data_source : AWS::AppSync::DataSource, "dataSource"

    define_shape_methods
  end

  class CreateDomainNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain name.
    member domain_name : ::String, "domainName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the certificate. This can be an
    # Certificate Manager (ACM) certificate or an Identity and Access
    # Management (IAM) server certificate.
    member certificate_arn : ::String, "certificateArn", required: true

    # A description of the `DomainName`.
    member description : ::String, "description"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateDomainNameResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration for the `DomainName`.
    member domain_name_config : AWS::AppSync::DomainNameConfig, "domainNameConfig"

    define_shape_methods
  end

  class CreateFunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The GraphQL API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The `Function` name. The function name does not have to be unique.
    member name : ::String, "name", required: true

    # The `Function` description.
    member description : ::String, "description"

    # **Required.**
    # The `Function` `DataSource` name.
    member data_source_name : ::String, "dataSourceName", required: true

    # The `Function` request mapping template. Functions support only the
    # 2018-05-29 version of the request mapping template.
    member request_mapping_template : ::String, "requestMappingTemplate"

    # The `Function` response mapping template.
    member response_mapping_template : ::String, "responseMappingTemplate"

    # The `version` of the request mapping template. Currently, the
    # supported value is 2018-05-29. Note that when using VTL and mapping
    # templates, the `functionVersion` is required.
    member function_version : ::String, "functionVersion"

    member sync_config : AWS::AppSync::SyncConfig, "syncConfig"

    # The maximum batching size for a resolver.
    member max_batch_size : ::Int32, "maxBatchSize"

    member runtime : AWS::AppSync::AppSyncRuntime, "runtime"

    # The `function` code that contains the request and response functions.
    # When code is used, the `runtime` is required. The `runtime` value must
    # be `APPSYNC_JS`.
    member code : ::String, "code"

    define_shape_methods
  end

  class CreateFunctionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `Function` object.
    member function_configuration : AWS::AppSync::FunctionConfiguration, "functionConfiguration"

    define_shape_methods
  end

  class CreateGraphqlApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A user-supplied name for the `GraphqlApi`.
    member name : ::String, "name", required: true

    # The Amazon CloudWatch Logs configuration.
    member log_config : AWS::AppSync::LogConfig, "logConfig"

    # **Required.**
    # The authentication type: API key, Identity and Access Management
    # (IAM), OpenID Connect (OIDC), Amazon Cognito user pools, or Lambda.
    member authentication_type : (AWS::AppSync::AuthenticationType | ::String), "authenticationType", converter: AWS::AppSync::Converters::AuthenticationType, required: true

    # The Amazon Cognito user pool configuration.
    member user_pool_config : AWS::AppSync::UserPoolConfig, "userPoolConfig"

    # The OIDC configuration.
    member open_id_connect_config : AWS::AppSync::OpenIDConnectConfig, "openIDConnectConfig"

    # A `TagMap` object.
    member tags : ::Hash(::String, ::String), "tags"

    # A list of additional authentication providers for the `GraphqlApi`
    # API.
    member additional_authentication_providers : ::Array(AWS::AppSync::AdditionalAuthenticationProvider), "additionalAuthenticationProviders"

    # A flag indicating whether to use X-Ray tracing for the `GraphqlApi`.
    member xray_enabled : ::Bool, "xrayEnabled"

    # Configuration for Lambda function authorization.
    member lambda_authorizer_config : AWS::AppSync::LambdaAuthorizerConfig, "lambdaAuthorizerConfig"

    # The value that indicates whether the GraphQL API is a standard API
    # (`GRAPHQL`) or merged API (`MERGED`).
    member api_type : (AWS::AppSync::GraphQLApiType | ::String), "apiType", converter: AWS::AppSync::Converters::GraphQLApiType

    # The Identity and Access Management service role ARN for a merged API.
    # The AppSync service assumes this role on behalf of the Merged API to
    # validate access to source APIs at runtime and to prompt the
    # `AUTO_MERGE` to update the merged API endpoint with the source API
    # changes automatically.
    member merged_api_execution_role_arn : ::String, "mergedApiExecutionRoleArn"

    # Sets the value of the GraphQL API to public (`GLOBAL`) or private
    # (`PRIVATE`). If no value is provided, the visibility will be set to
    # `GLOBAL` by default. This value cannot be changed once the API has
    # been created.
    member visibility : (AWS::AppSync::GraphQLApiVisibility | ::String), "visibility", converter: AWS::AppSync::Converters::GraphQLApiVisibility

    # The owner contact information for an API resource.
    #
    # This field accepts any string input with a length of 0 - 256
    # characters.
    member owner_contact : ::String, "ownerContact"

    # Sets the value of the GraphQL API to enable (`ENABLED`) or disable
    # (`DISABLED`) introspection. If no value is provided, the introspection
    # configuration will be set to `ENABLED` by default. This field will
    # produce an error if the operation attempts to use the introspection
    # feature while this field is disabled.
    #
    # For more information about introspection, see [GraphQL
    # introspection](https://graphql.org/learn/introspection/).
    member introspection_config : (AWS::AppSync::GraphQLApiIntrospectionConfig | ::String), "introspectionConfig", converter: AWS::AppSync::Converters::GraphQLApiIntrospectionConfig

    # The maximum depth a query can have in a single request. Depth refers
    # to the amount of nested levels allowed in the body of query. The
    # default value is `0` (or unspecified), which indicates there's no
    # depth limit. If you set a limit, it can be between `1` and `75` nested
    # levels. This field will produce a limit error if the operation falls
    # out of bounds.
    #
    # Note that fields can still be set to nullable or non-nullable. If a
    # non-nullable field produces an error, the error will be thrown upwards
    # to the first nullable field available.
    member query_depth_limit : ::Int32, "queryDepthLimit"

    # The maximum number of resolvers that can be invoked in a single
    # request. The default value is `0` (or unspecified), which will set the
    # limit to `10000`. When specified, the limit value can be between `1`
    # and `10000`. This field will produce a limit error if the operation
    # falls out of bounds.
    member resolver_count_limit : ::Int32, "resolverCountLimit"

    # The `enhancedMetricsConfig` object.
    member enhanced_metrics_config : AWS::AppSync::EnhancedMetricsConfig, "enhancedMetricsConfig"

    define_shape_methods
  end

  class CreateGraphqlApiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `GraphqlApi`.
    member graphql_api : AWS::AppSync::GraphqlApi, "graphqlApi"

    define_shape_methods
  end

  class CreateResolverRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID for the GraphQL API for which the resolver is being created.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The name of the `Type`.
    member type_name : ::String, "typeName", ignore_serialize: true, required: true, http: {location: :label, wire: "typeName"}

    # **Required.**
    # The name of the field to attach the resolver to.
    member field_name : ::String, "fieldName", required: true

    # The name of the data source for which the resolver is being created.
    member data_source_name : ::String, "dataSourceName"

    # The mapping template to use for requests.
    #
    # A resolver uses a request mapping template to convert a GraphQL
    # expression into a format that a data source can understand. Mapping
    # templates are written in Apache Velocity Template Language (VTL).
    #
    # VTL request mapping templates are optional when using an Lambda data
    # source. For all other data sources, VTL request and response mapping
    # templates are required.
    member request_mapping_template : ::String, "requestMappingTemplate"

    # The mapping template to use for responses from the data source.
    member response_mapping_template : ::String, "responseMappingTemplate"

    # The resolver type.
    #
    # - **UNIT**: A UNIT resolver type. A UNIT resolver is the default
    #   resolver type. You can use a UNIT resolver to run a GraphQL query
    #   against a single data source.
    # - **PIPELINE**: A PIPELINE resolver type. You can use a PIPELINE
    #   resolver to invoke a series of `Function` objects in a serial
    #   manner. You can use a pipeline resolver to run a GraphQL query
    #   against multiple data sources.
    member kind : (AWS::AppSync::ResolverKind | ::String), "kind", converter: AWS::AppSync::Converters::ResolverKind

    # The `PipelineConfig`.
    member pipeline_config : AWS::AppSync::PipelineConfig, "pipelineConfig"

    # The `SyncConfig` for a resolver attached to a versioned data source.
    member sync_config : AWS::AppSync::SyncConfig, "syncConfig"

    # The caching configuration for the resolver.
    member caching_config : AWS::AppSync::CachingConfig, "cachingConfig"

    # The maximum batching size for a resolver.
    member max_batch_size : ::Int32, "maxBatchSize"

    member runtime : AWS::AppSync::AppSyncRuntime, "runtime"

    # The `resolver` code that contains the request and response functions.
    # When code is used, the `runtime` is required. The `runtime` value must
    # be `APPSYNC_JS`.
    member code : ::String, "code"

    # Enables or disables enhanced resolver metrics for specified resolvers.
    # Note that `metricsConfig` won't be used unless the
    # `resolverLevelMetricsBehavior` value is set to `PER_RESOLVER_METRICS`.
    # If the `resolverLevelMetricsBehavior` is set to
    # `FULL_REQUEST_RESOLVER_METRICS` instead, `metricsConfig` will be
    # ignored. However, you can still set its value.
    #
    # `metricsConfig` can be `ENABLED` or `DISABLED`.
    member metrics_config : (AWS::AppSync::ResolverLevelMetricsConfig | ::String), "metricsConfig", converter: AWS::AppSync::Converters::ResolverLevelMetricsConfig

    define_shape_methods
  end

  class CreateResolverResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `Resolver` object.
    member resolver : AWS::AppSync::Resolver, "resolver"

    define_shape_methods
  end

  class CreateTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The type definition, in GraphQL Schema Definition Language (SDL)
    # format.
    #
    # For more information, see the [GraphQL SDL
    # documentation](http://graphql.org/learn/schema/).
    member definition : ::String, "definition", required: true

    # **Required.**
    # The type format: SDL or JSON.
    member format : (AWS::AppSync::TypeDefinitionFormat | ::String), "format", converter: AWS::AppSync::Converters::TypeDefinitionFormat, required: true

    define_shape_methods
  end

  class CreateTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `Type` object.
    member type_ : AWS::AppSync::Type, "type"

    define_shape_methods
  end

  # Describes a data source.
  class DataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data source Amazon Resource Name (ARN).
    member data_source_arn : ::String, "dataSourceArn"

    # The name of the data source.
    member name : ::String, "name"

    # The description of the data source.
    member description : ::String, "description"

    # The type of the data source.
    #
    # - **AWS_LAMBDA**: The data source is an Lambda function.
    # - **AMAZON_DYNAMODB**: The data source is an Amazon DynamoDB table.
    # - **AMAZON_ELASTICSEARCH**: The data source is an Amazon OpenSearch
    #   Service domain.
    # - **AMAZON_OPENSEARCH_SERVICE**: The data source is an Amazon
    #   OpenSearch Service domain.
    # - **AMAZON_EVENTBRIDGE**: The data source is an Amazon EventBridge
    #   configuration.
    # - **AMAZON_BEDROCK_RUNTIME**: The data source is the Amazon Bedrock
    #   runtime.
    # - **NONE**: There is no data source. Use this type when you want to
    #   invoke a GraphQL operation without connecting to a data source, such
    #   as when you're performing data transformation with resolvers or
    #   invoking a subscription from a mutation.
    # - **HTTP**: The data source is an HTTP endpoint.
    # - **RELATIONAL_DATABASE**: The data source is a relational database.
    member type_ : (AWS::AppSync::DataSourceType | ::String), "type", converter: AWS::AppSync::Converters::DataSourceType

    # The Identity and Access Management (IAM) service role Amazon Resource
    # Name (ARN) for the data source. The system assumes this role when
    # accessing the data source.
    member service_role_arn : ::String, "serviceRoleArn"

    # DynamoDB settings.
    member dynamodb_config : AWS::AppSync::DynamodbDataSourceConfig, "dynamodbConfig"

    # Lambda settings.
    member lambda_config : AWS::AppSync::LambdaDataSourceConfig, "lambdaConfig"

    # Amazon OpenSearch Service settings.
    member elasticsearch_config : AWS::AppSync::ElasticsearchDataSourceConfig, "elasticsearchConfig"

    # Amazon OpenSearch Service settings.
    member open_search_service_config : AWS::AppSync::OpenSearchServiceDataSourceConfig, "openSearchServiceConfig"

    # HTTP endpoint settings.
    member http_config : AWS::AppSync::HttpDataSourceConfig, "httpConfig"

    # Relational database settings.
    member relational_database_config : AWS::AppSync::RelationalDatabaseDataSourceConfig, "relationalDatabaseConfig"

    # Amazon EventBridge settings.
    member event_bridge_config : AWS::AppSync::EventBridgeDataSourceConfig, "eventBridgeConfig"

    # Enables or disables enhanced data source metrics for specified data
    # sources. Note that `metricsConfig` won't be used unless the
    # `dataSourceLevelMetricsBehavior` value is set to
    # `PER_DATA_SOURCE_METRICS`. If the `dataSourceLevelMetricsBehavior` is
    # set to `FULL_REQUEST_DATA_SOURCE_METRICS` instead, `metricsConfig`
    # will be ignored. However, you can still set its value.
    #
    # `metricsConfig` can be `ENABLED` or `DISABLED`.
    member metrics_config : (AWS::AppSync::DataSourceLevelMetricsConfig | ::String), "metricsConfig", converter: AWS::AppSync::Converters::DataSourceLevelMetricsConfig

    define_shape_methods
  end

  # Contains the introspected data that was retrieved from the data source.
  class DataSourceIntrospectionModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the model. For example, this could be the name of a single
    # table in a database.
    member name : ::String, "name"

    # The `DataSourceIntrospectionModelField` object data.
    member fields : ::Array(AWS::AppSync::DataSourceIntrospectionModelField), "fields"

    # The primary key stored as a `DataSourceIntrospectionModelIndex`
    # object.
    member primary_key : AWS::AppSync::DataSourceIntrospectionModelIndex, "primaryKey"

    # The array of `DataSourceIntrospectionModelIndex` objects.
    member indexes : ::Array(AWS::AppSync::DataSourceIntrospectionModelIndex), "indexes"

    # Contains the output of the SDL that was generated from the
    # introspected types. This is controlled by the `includeModelsSDL`
    # parameter of the `GetDataSourceIntrospection` operation.
    member sdl : ::String, "sdl"

    define_shape_methods
  end

  # Represents the fields that were retrieved from the introspected data.
  class DataSourceIntrospectionModelField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the field that was retrieved from the introspected data.
    member name : ::String, "name"

    # The `DataSourceIntrospectionModelFieldType` object data.
    member type_ : AWS::AppSync::DataSourceIntrospectionModelFieldType, "type"

    # The length value of the introspected field.
    member length : ::Int64, "length", default: 0_i64

    define_shape_methods
  end

  # Represents the type data for each field retrieved from the
  # introspection.
  class DataSourceIntrospectionModelFieldType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the classification of data. For example, this could be set
    # to values like `Scalar` or `NonNull` to indicate a fundamental
    # property of the field.
    #
    # Valid values include:
    #
    # - `Scalar`: Indicates the value is a primitive type (scalar).
    # - `NonNull`: Indicates the field cannot be `null`.
    # - `List`: Indicates the field contains a list.
    member kind : ::String, "kind"

    # The name of the data type that represents the field. For example,
    # `String` is a valid `name` value.
    member name : ::String, "name"

    # The `DataSourceIntrospectionModelFieldType` object data. The `type` is
    # only present if `DataSourceIntrospectionModelFieldType.kind` is set to
    # `NonNull` or `List`.
    #
    # The `type` typically contains its own `kind` and `name` fields to
    # represent the actual type data. For instance, `type` could contain a
    # `kind` value of `Scalar` with a `name` value of `String`. The values
    # `Scalar` and `String` will be collectively stored in the `values`
    # field.
    member type_ : AWS::AppSync::DataSourceIntrospectionModelFieldType, "type"

    # The values of the `type` field. This field represents the AppSync data
    # type equivalent of the introspected field.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  # The index that was retrieved from the introspected data.
  class DataSourceIntrospectionModelIndex
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the index.
    member name : ::String, "name"

    # The fields of the index.
    member fields : ::Array(::String), "fields"

    define_shape_methods
  end

  # Represents the output of a `DataSourceIntrospectionResult`. This is the
  # populated result of a `GetDataSourceIntrospection` operation.
  class DataSourceIntrospectionResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The array of `DataSourceIntrospectionModel` objects.
    member models : ::Array(AWS::AppSync::DataSourceIntrospectionModel), "models"

    # Determines the number of types to be returned in a single response
    # before paginating. This value is typically taken from `nextToken`
    # value from the previous response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppSync::DataSourceIntrospectionStatus, DataSourceIntrospectionStatus,
    {Processing, "PROCESSING", ""},
    {Failed, "FAILED", ""},
    {Success, "SUCCESS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppSync::DataSourceLevelMetricsBehavior, DataSourceLevelMetricsBehavior,
    {FullRequestDataSourceMetrics, "FULL_REQUEST_DATA_SOURCE_METRICS", ""},
    {PerDataSourceMetrics, "PER_DATA_SOURCE_METRICS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppSync::DataSourceLevelMetricsConfig, DataSourceLevelMetricsConfig,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppSync::DataSourceType, DataSourceType,
    {AwsLambda, "AWS_LAMBDA", ""},
    {AmazonDynamodb, "AMAZON_DYNAMODB", ""},
    {AmazonElasticsearch, "AMAZON_ELASTICSEARCH", ""},
    {None, "NONE", ""},
    {Http, "HTTP", ""},
    {RelationalDatabase, "RELATIONAL_DATABASE", ""},
    {AmazonOpensearchService, "AMAZON_OPENSEARCH_SERVICE", ""},
    {AmazonEventbridge, "AMAZON_EVENTBRIDGE", ""},
    {AmazonBedrockRuntime, "AMAZON_BEDROCK_RUNTIME", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppSync::DefaultAction, DefaultAction,
    {Allow, "ALLOW", ""},
    {Deny, "DENY", ""},
  )

  # Represents the input of a `DeleteApiCache` operation.
  class DeleteApiCacheRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    define_shape_methods
  end

  # Represents the output of a `DeleteApiCache` operation.
  class DeleteApiCacheResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteApiKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The ID for the API key.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteApiKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `Api` ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    define_shape_methods
  end

  class DeleteApiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteChannelNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the `Api` associated with the `ChannelNamespace`.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The name of the `ChannelNamespace`.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class DeleteChannelNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The name of the data source.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class DeleteDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDomainNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain name.
    member domain_name : ::String, "domainName", ignore_serialize: true, required: true, http: {location: :label, wire: "domainName"}

    define_shape_methods
  end

  class DeleteDomainNameResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteFunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The GraphQL API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The `Function` ID.
    member function_id : ::String, "functionId", ignore_serialize: true, required: true, http: {location: :label, wire: "functionId"}

    define_shape_methods
  end

  class DeleteFunctionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteGraphqlApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    define_shape_methods
  end

  class DeleteGraphqlApiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteResolverRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The name of the resolver type.
    member type_name : ::String, "typeName", ignore_serialize: true, required: true, http: {location: :label, wire: "typeName"}

    # **Required.**
    # The resolver field name.
    member field_name : ::String, "fieldName", ignore_serialize: true, required: true, http: {location: :label, wire: "fieldName"}

    define_shape_methods
  end

  class DeleteResolverResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The type name.
    member type_name : ::String, "typeName", ignore_serialize: true, required: true, http: {location: :label, wire: "typeName"}

    define_shape_methods
  end

  class DeleteTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Describes a Delta Sync configuration.
  class DeltaSyncConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of minutes that an Item is stored in the data source.
    member base_table_ttl : ::Int64, "baseTableTTL", default: 0_i64

    # The Delta Sync table name.
    member delta_sync_table_name : ::String, "deltaSyncTableName"

    # The number of minutes that a Delta Sync log entry is stored in the
    # Delta Sync table.
    member delta_sync_table_ttl : ::Int64, "deltaSyncTableTTL", default: 0_i64

    define_shape_methods
  end

  class DisassociateApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain name.
    member domain_name : ::String, "domainName", ignore_serialize: true, required: true, http: {location: :label, wire: "domainName"}

    define_shape_methods
  end

  class DisassociateApiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateMergedGraphqlApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the AppSync Source API. This is generated by the
    # AppSync service. In most cases, source APIs (especially in your
    # account) only require the API ID value or ARN of the source API.
    # However, source APIs from other accounts (cross-account use cases)
    # strictly require the full resource ARN of the source API.
    member source_api_identifier : ::String, "sourceApiIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "sourceApiIdentifier"}

    # **Required.**
    # The ID generated by the AppSync service for the source API
    # association.
    member association_id : ::String, "associationId", ignore_serialize: true, required: true, http: {location: :label, wire: "associationId"}

    define_shape_methods
  end

  class DisassociateMergedGraphqlApiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state of the source API association.
    member source_api_association_status : (AWS::AppSync::SourceApiAssociationStatus | ::String), "sourceApiAssociationStatus", converter: AWS::AppSync::Converters::SourceApiAssociationStatus

    define_shape_methods
  end

  class DisassociateSourceGraphqlApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the AppSync Merged API. This is generated by the
    # AppSync service. In most cases, Merged APIs (especially in your
    # account) only require the API ID value or ARN of the merged API.
    # However, Merged APIs in other accounts (cross-account use cases)
    # strictly require the full resource ARN of the merged API.
    member merged_api_identifier : ::String, "mergedApiIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "mergedApiIdentifier"}

    # **Required.**
    # The ID generated by the AppSync service for the source API
    # association.
    member association_id : ::String, "associationId", ignore_serialize: true, required: true, http: {location: :label, wire: "associationId"}

    define_shape_methods
  end

  class DisassociateSourceGraphqlApiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state of the source API association.
    member source_api_association_status : (AWS::AppSync::SourceApiAssociationStatus | ::String), "sourceApiAssociationStatus", converter: AWS::AppSync::Converters::SourceApiAssociationStatus

    define_shape_methods
  end

  # Describes a configuration for a custom domain.
  class DomainNameConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The domain name.
    member domain_name : ::String, "domainName"

    # A description of the `DomainName` configuration.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the certificate. This can be an
    # Certificate Manager (ACM) certificate or an Identity and Access
    # Management (IAM) server certificate.
    member certificate_arn : ::String, "certificateArn"

    # The domain name that AppSync provides.
    member appsync_domain_name : ::String, "appsyncDomainName"

    # The ID of your Amazon Route 53 hosted zone.
    member hosted_zone_id : ::String, "hostedZoneId"

    member tags : ::Hash(::String, ::String), "tags"

    # The Amazon Resource Name (ARN) of the domain name.
    member domain_name_arn : ::String, "domainNameArn"

    define_shape_methods
  end

  # Describes an Amazon DynamoDB data source configuration.
  class DynamodbDataSourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The table name.
    member table_name : ::String, "tableName", required: true

    # **Required.**
    # The Amazon Web Services Region.
    member aws_region : ::String, "awsRegion", required: true

    # Set to TRUE to use Amazon Cognito credentials with this data source.
    member use_caller_credentials : ::Bool, "useCallerCredentials", default: false

    # The `DeltaSyncConfig` for a versioned data source.
    member delta_sync_config : AWS::AppSync::DeltaSyncConfig, "deltaSyncConfig"

    # Set to TRUE to use Conflict Detection and Resolution with this data
    # source.
    member versioned : ::Bool, "versioned", default: false

    define_shape_methods
  end

  # Describes an OpenSearch data source configuration.
  #
  # As of September 2021, Amazon Elasticsearch service is Amazon OpenSearch
  # Service. This configuration is deprecated. For new data sources, use
  # OpenSearchServiceDataSourceConfig to specify an OpenSearch data source.
  class ElasticsearchDataSourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The endpoint.
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    # The Amazon Web Services Region.
    member aws_region : ::String, "awsRegion", required: true

    define_shape_methods
  end

  # Enables and controls the enhanced metrics feature. Enhanced metrics emit
  # granular data on API usage and performance such as AppSync request and
  # error counts, latency, and cache hits/misses. All enhanced metric data
  # is sent to your CloudWatch account, and you can configure the types of
  # data that will be sent.
  #
  # Enhanced metrics can be configured at the resolver, data source, and
  # operation levels. `EnhancedMetricsConfig` contains three required
  # parameters, each controlling one of these categories:
  #
  # - `resolverLevelMetricsBehavior`: Controls how resolver metrics will be
  #   emitted to CloudWatch. Resolver metrics include: - GraphQL errors: The
  #   number of GraphQL errors that occurred. - Requests: The number of
  #   invocations that occurred during a request. - Latency: The time to
  #   complete a resolver invocation. - Cache hits: The number of cache hits
  #   during a request. - Cache misses: The number of cache misses during a
  #   request. These metrics can be emitted to CloudWatch per resolver or
  #   for all resolvers in the request. Metrics will be recorded by API ID
  #   and resolver name. `resolverLevelMetricsBehavior` accepts one of these
  #   values at a time: - `FULL_REQUEST_RESOLVER_METRICS`: Records and emits
  #   metric data for all resolvers in the request. -
  #   `PER_RESOLVER_METRICS`: Records and emits metric data for resolvers
  #   that have the `metricsConfig` value set to `ENABLED`.
  # - `dataSourceLevelMetricsBehavior`: Controls how data source metrics
  #   will be emitted to CloudWatch. Data source metrics include: -
  #   Requests: The number of invocations that occured during a request. -
  #   Latency: The time to complete a data source invocation. - Errors: The
  #   number of errors that occurred during a data source invocation. These
  #   metrics can be emitted to CloudWatch per data source or for all data
  #   sources in the request. Metrics will be recorded by API ID and data
  #   source name. `dataSourceLevelMetricsBehavior` accepts one of these
  #   values at a time: - `FULL_REQUEST_DATA_SOURCE_METRICS`: Records and
  #   emits metric data for all data sources in the request. -
  #   `PER_DATA_SOURCE_METRICS`: Records and emits metric data for data
  #   sources that have the `metricsConfig` value set to `ENABLED`.
  # - `operationLevelMetricsConfig`: Controls how operation metrics will be
  #   emitted to CloudWatch. Operation metrics include: - Requests: The
  #   number of times a specified GraphQL operation was called. - GraphQL
  #   errors: The number of GraphQL errors that occurred during a specified
  #   GraphQL operation. Metrics will be recorded by API ID and operation
  #   name. You can set the value to `ENABLED` or `DISABLED`.
  class EnhancedMetricsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Controls how resolver metrics will be emitted to CloudWatch. Resolver
    # metrics include:
    #
    # - GraphQL errors: The number of GraphQL errors that occurred.
    # - Requests: The number of invocations that occurred during a request.
    # - Latency: The time to complete a resolver invocation.
    # - Cache hits: The number of cache hits during a request.
    # - Cache misses: The number of cache misses during a request.
    #
    # These metrics can be emitted to CloudWatch per resolver or for all
    # resolvers in the request. Metrics will be recorded by API ID and
    # resolver name. `resolverLevelMetricsBehavior` accepts one of these
    # values at a time:
    #
    # - `FULL_REQUEST_RESOLVER_METRICS`: Records and emits metric data for
    #   all resolvers in the request.
    # - `PER_RESOLVER_METRICS`: Records and emits metric data for resolvers
    #   that have the `metricsConfig` value set to `ENABLED`.
    member resolver_level_metrics_behavior : (AWS::AppSync::ResolverLevelMetricsBehavior | ::String), "resolverLevelMetricsBehavior", converter: AWS::AppSync::Converters::ResolverLevelMetricsBehavior, required: true

    # **Required.**
    # Controls how data source metrics will be emitted to CloudWatch. Data
    # source metrics include:
    #
    # - Requests: The number of invocations that occured during a request.
    # - Latency: The time to complete a data source invocation.
    # - Errors: The number of errors that occurred during a data source
    #   invocation.
    #
    # These metrics can be emitted to CloudWatch per data source or for all
    # data sources in the request. Metrics will be recorded by API ID and
    # data source name. `dataSourceLevelMetricsBehavior` accepts one of
    # these values at a time:
    #
    # - `FULL_REQUEST_DATA_SOURCE_METRICS`: Records and emits metric data
    #   for all data sources in the request.
    # - `PER_DATA_SOURCE_METRICS`: Records and emits metric data for data
    #   sources that have the `metricsConfig` value set to `ENABLED`.
    member data_source_level_metrics_behavior : (AWS::AppSync::DataSourceLevelMetricsBehavior | ::String), "dataSourceLevelMetricsBehavior", converter: AWS::AppSync::Converters::DataSourceLevelMetricsBehavior, required: true

    # **Required.**
    # Controls how operation metrics will be emitted to CloudWatch.
    # Operation metrics include:
    #
    # - Requests: The number of times a specified GraphQL operation was
    #   called.
    # - GraphQL errors: The number of GraphQL errors that occurred during a
    #   specified GraphQL operation.
    #
    # Metrics will be recorded by API ID and operation name. You can set the
    # value to `ENABLED` or `DISABLED`.
    member operation_level_metrics_config : (AWS::AppSync::OperationLevelMetricsConfig | ::String), "operationLevelMetricsConfig", converter: AWS::AppSync::Converters::OperationLevelMetricsConfig, required: true

    define_shape_methods
  end

  # Contains the list of errors generated. When using JavaScript, this will
  # apply to the request or response function evaluation.
  class ErrorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error payload.
    member message : ::String, "message"

    define_shape_methods
  end

  # Contains the list of errors from a code evaluation response.
  class EvaluateCodeErrorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error payload.
    member message : ::String, "message"

    # Contains the list of `CodeError` objects.
    member code_errors : ::Array(AWS::AppSync::CodeError), "codeErrors"

    define_shape_methods
  end

  class EvaluateCodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The runtime to be used when evaluating the code. Currently, only the
    # `APPSYNC_JS` runtime is supported.
    member runtime : AWS::AppSync::AppSyncRuntime, "runtime", required: true

    # **Required.**
    # The code definition to be evaluated. Note that `code` and `runtime`
    # are both required for this action. The `runtime` value must be
    # `APPSYNC_JS`.
    member code : ::String, "code", required: true

    # **Required.**
    # The map that holds all of the contextual information for your resolver
    # invocation. A `context` is required for this action.
    member context : ::String, "context", required: true

    # The function within the code to be evaluated. If provided, the valid
    # values are `request` and `response`.
    member function : ::String, "function"

    define_shape_methods
  end

  class EvaluateCodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The result of the evaluation operation.
    member evaluation_result : ::String, "evaluationResult"

    # Contains the payload of the response error.
    member error : AWS::AppSync::EvaluateCodeErrorDetail, "error"

    # A list of logs that were generated by calls to `util.log.info` and
    # `util.log.error` in the evaluated code.
    member logs : ::Array(::String), "logs"

    # An object available inside each resolver and function handler. A
    # single `stash` object lives through a single resolver run. Therefore,
    # you can use the stash to pass arbitrary data across request and
    # response handlers and across functions in a pipeline resolver.
    member stash : ::String, "stash"

    # The list of runtime errors that are added to the GraphQL operation
    # response.
    member out_errors : ::String, "outErrors"

    define_shape_methods
  end

  class EvaluateMappingTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The mapping template; this can be a request or response template. A
    # `template` is required for this action.
    member template : ::String, "template", required: true

    # **Required.**
    # The map that holds all of the contextual information for your resolver
    # invocation. A `context` is required for this action.
    member context : ::String, "context", required: true

    define_shape_methods
  end

  class EvaluateMappingTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The mapping template; this can be a request or response template.
    member evaluation_result : ::String, "evaluationResult"

    # The `ErrorDetail` object.
    member error : AWS::AppSync::ErrorDetail, "error"

    # A list of logs that were generated by calls to `util.log.info` and
    # `util.log.error` in the evaluated code.
    member logs : ::Array(::String), "logs"

    # An object available inside each resolver and function handler. A
    # single `stash` object lives through a single resolver run. Therefore,
    # you can use the stash to pass arbitrary data across request and
    # response handlers and across functions in a pipeline resolver.
    member stash : ::String, "stash"

    # The list of runtime errors that are added to the GraphQL operation
    # response.
    member out_errors : ::String, "outErrors"

    define_shape_methods
  end

  # Describes an Amazon EventBridge bus data source configuration.
  class EventBridgeDataSourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the event bus. For more information about event buses, see
    # [Amazon EventBridge event
    # buses](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-event-bus.html).
    member event_bus_arn : ::String, "eventBusArn", required: true

    define_shape_methods
  end

  # Describes the authorization configuration for connections, message
  # publishing, message subscriptions, and logging for an Event API.
  class EventConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of authorization providers.
    member auth_providers : ::Array(AWS::AppSync::AuthProvider), "authProviders", required: true

    # **Required.**
    # A list of valid authorization modes for the Event API connections.
    member connection_auth_modes : ::Array(AWS::AppSync::AuthMode), "connectionAuthModes", required: true

    # **Required.**
    # A list of valid authorization modes for the Event API publishing.
    member default_publish_auth_modes : ::Array(AWS::AppSync::AuthMode), "defaultPublishAuthModes", required: true

    # **Required.**
    # A list of valid authorization modes for the Event API subscriptions.
    member default_subscribe_auth_modes : ::Array(AWS::AppSync::AuthMode), "defaultSubscribeAuthModes", required: true

    # The CloudWatch Logs configuration for the Event API.
    member log_config : AWS::AppSync::EventLogConfig, "logConfig"

    define_shape_methods
  end

  # Describes the CloudWatch Logs configuration for the Event API.
  class EventLogConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of information to log for the Event API.
    member log_level : (AWS::AppSync::EventLogLevel | ::String), "logLevel", converter: AWS::AppSync::Converters::EventLogLevel, required: true

    # **Required.**
    # The IAM service role that AppSync assumes to publish CloudWatch Logs
    # in your account.
    member cloud_watch_logs_role_arn : ::String, "cloudWatchLogsRoleArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppSync::EventLogLevel, EventLogLevel,
    {None, "NONE", ""},
    {Error, "ERROR", ""},
    {All, "ALL", ""},
    {Info, "INFO", ""},
    {Debug, "DEBUG", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppSync::FieldLogLevel, FieldLogLevel,
    {None, "NONE", ""},
    {Error, "ERROR", ""},
    {All, "ALL", ""},
    {Info, "INFO", ""},
    {Debug, "DEBUG", ""},
  )

  # Represents the input of a `FlushApiCache` operation.
  class FlushApiCacheRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    define_shape_methods
  end

  # Represents the output of a `FlushApiCache` operation.
  class FlushApiCacheResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A function is a reusable entity. You can use multiple functions to
  # compose the resolver logic.
  class FunctionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique ID representing the `Function` object.
    member function_id : ::String, "functionId"

    # The Amazon Resource Name (ARN) of the `Function` object.
    member function_arn : ::String, "functionArn"

    # The name of the `Function` object.
    member name : ::String, "name"

    # The `Function` description.
    member description : ::String, "description"

    # The name of the `DataSource`.
    member data_source_name : ::String, "dataSourceName"

    # The `Function` request mapping template. Functions support only the
    # 2018-05-29 version of the request mapping template.
    member request_mapping_template : ::String, "requestMappingTemplate"

    # The `Function` response mapping template.
    member response_mapping_template : ::String, "responseMappingTemplate"

    # The version of the request mapping template. Currently, only the
    # 2018-05-29 version of the template is supported.
    member function_version : ::String, "functionVersion"

    member sync_config : AWS::AppSync::SyncConfig, "syncConfig"

    # The maximum batching size for a resolver.
    member max_batch_size : ::Int32, "maxBatchSize", default: 0

    member runtime : AWS::AppSync::AppSyncRuntime, "runtime"

    # The `function` code that contains the request and response functions.
    # When code is used, the `runtime` is required. The `runtime` value must
    # be `APPSYNC_JS`.
    member code : ::String, "code"

    define_shape_methods
  end

  class GetApiAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain name.
    member domain_name : ::String, "domainName", ignore_serialize: true, required: true, http: {location: :label, wire: "domainName"}

    define_shape_methods
  end

  class GetApiAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ApiAssociation` object.
    member api_association : AWS::AppSync::ApiAssociation, "apiAssociation"

    define_shape_methods
  end

  # Represents the input of a `GetApiCache` operation.
  class GetApiCacheRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    define_shape_methods
  end

  # Represents the output of a `GetApiCache` operation.
  class GetApiCacheResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ApiCache` object.
    member api_cache : AWS::AppSync::ApiCache, "apiCache"

    define_shape_methods
  end

  class GetApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `Api` ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    define_shape_methods
  end

  class GetApiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `Api` object.
    member api : AWS::AppSync::Api, "api"

    define_shape_methods
  end

  class GetChannelNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `Api` ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The name of the `ChannelNamespace`.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class GetChannelNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChannelNamespace` object.
    member channel_namespace : AWS::AppSync::ChannelNamespace, "channelNamespace"

    define_shape_methods
  end

  class GetDataSourceIntrospectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The introspection ID. Each introspection contains a unique ID that can
    # be used to reference the instrospection record.
    member introspection_id : ::String, "introspectionId", ignore_serialize: true, required: true, http: {location: :label, wire: "introspectionId"}

    # A boolean flag that determines whether SDL should be generated for
    # introspected types. If set to `true`, each model will contain an `sdl`
    # property that contains the SDL for that type. The SDL only contains
    # the type data and no additional metadata or directives.
    member include_models_sdl : ::Bool, "includeModelsSDL", ignore_serialize: true, http: {location: :query, wire: "includeModelsSDL"}

    # Determines the number of types to be returned in a single response
    # before paginating. This value is typically taken from `nextToken`
    # value from the previous response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of introspected types that will be returned in a
    # single response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class GetDataSourceIntrospectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The introspection ID. Each introspection contains a unique ID that can
    # be used to reference the instrospection record.
    member introspection_id : ::String, "introspectionId"

    # The status of the introspection during retrieval. By default, when a
    # new instrospection is being retrieved, the status will be set to
    # `PROCESSING`. Once the operation has been completed, the status will
    # change to `SUCCESS` or `FAILED` depending on how the data was parsed.
    # A `FAILED` operation will return an error and its details as an
    # `introspectionStatusDetail`.
    member introspection_status : (AWS::AppSync::DataSourceIntrospectionStatus | ::String), "introspectionStatus", converter: AWS::AppSync::Converters::DataSourceIntrospectionStatus

    # The error detail field. When a `FAILED` `introspectionStatus` is
    # returned, the `introspectionStatusDetail` will also return the exact
    # error that was generated during the operation.
    member introspection_status_detail : ::String, "introspectionStatusDetail"

    # The `DataSourceIntrospectionResult` object data.
    member introspection_result : AWS::AppSync::DataSourceIntrospectionResult, "introspectionResult"

    define_shape_methods
  end

  class GetDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The name of the data source.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class GetDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `DataSource` object.
    member data_source : AWS::AppSync::DataSource, "dataSource"

    define_shape_methods
  end

  class GetDomainNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain name.
    member domain_name : ::String, "domainName", ignore_serialize: true, required: true, http: {location: :label, wire: "domainName"}

    define_shape_methods
  end

  class GetDomainNameResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration for the `DomainName`.
    member domain_name_config : AWS::AppSync::DomainNameConfig, "domainNameConfig"

    define_shape_methods
  end

  class GetFunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The GraphQL API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The `Function` ID.
    member function_id : ::String, "functionId", ignore_serialize: true, required: true, http: {location: :label, wire: "functionId"}

    define_shape_methods
  end

  class GetFunctionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `Function` object.
    member function_configuration : AWS::AppSync::FunctionConfiguration, "functionConfiguration"

    define_shape_methods
  end

  class GetGraphqlApiEnvironmentVariablesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the API from which the environmental variable list will be
    # retrieved.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    define_shape_methods
  end

  class GetGraphqlApiEnvironmentVariablesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The payload containing each environmental variable in the `"key" :
    # "value"` format.
    member environment_variables : ::Hash(::String, ::String), "environmentVariables"

    define_shape_methods
  end

  class GetGraphqlApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID for the GraphQL API.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    define_shape_methods
  end

  class GetGraphqlApiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `GraphqlApi` object.
    member graphql_api : AWS::AppSync::GraphqlApi, "graphqlApi"

    define_shape_methods
  end

  class GetIntrospectionSchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The schema format: SDL or JSON.
    member format : (AWS::AppSync::OutputType | ::String), "format", converter: AWS::AppSync::Converters::OutputType, ignore_serialize: true, required: true, http: {location: :query, wire: "format"}

    # A flag that specifies whether the schema introspection should contain
    # directives.
    member include_directives : ::Bool, "includeDirectives", ignore_serialize: true, http: {location: :query, wire: "includeDirectives"}

    define_shape_methods
  end

  class GetIntrospectionSchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The schema, in GraphQL Schema Definition Language (SDL) format.
    #
    # For more information, see the [GraphQL SDL
    # documentation](http://graphql.org/learn/schema/).
    member schema : ::Bytes, "schema", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    define_shape_methods
  end

  class GetResolverRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The resolver type name.
    member type_name : ::String, "typeName", ignore_serialize: true, required: true, http: {location: :label, wire: "typeName"}

    # **Required.**
    # The resolver field name.
    member field_name : ::String, "fieldName", ignore_serialize: true, required: true, http: {location: :label, wire: "fieldName"}

    define_shape_methods
  end

  class GetResolverResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `Resolver` object.
    member resolver : AWS::AppSync::Resolver, "resolver"

    define_shape_methods
  end

  class GetSchemaCreationStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    define_shape_methods
  end

  class GetSchemaCreationStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current state of the schema (PROCESSING, FAILED, SUCCESS, or
    # NOT_APPLICABLE). When the schema is in the ACTIVE state, you can add
    # data.
    member status : (AWS::AppSync::SchemaStatus | ::String), "status", converter: AWS::AppSync::Converters::SchemaStatus

    # Detailed information about the status of the schema creation
    # operation.
    member details : ::String, "details"

    define_shape_methods
  end

  class GetSourceApiAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the AppSync Merged API. This is generated by the
    # AppSync service. In most cases, Merged APIs (especially in your
    # account) only require the API ID value or ARN of the merged API.
    # However, Merged APIs in other accounts (cross-account use cases)
    # strictly require the full resource ARN of the merged API.
    member merged_api_identifier : ::String, "mergedApiIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "mergedApiIdentifier"}

    # **Required.**
    # The ID generated by the AppSync service for the source API
    # association.
    member association_id : ::String, "associationId", ignore_serialize: true, required: true, http: {location: :label, wire: "associationId"}

    define_shape_methods
  end

  class GetSourceApiAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `SourceApiAssociation` object data.
    member source_api_association : AWS::AppSync::SourceApiAssociation, "sourceApiAssociation"

    define_shape_methods
  end

  class GetTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The type name.
    member type_name : ::String, "typeName", ignore_serialize: true, required: true, http: {location: :label, wire: "typeName"}

    # **Required.**
    # The type format: SDL or JSON.
    member format : (AWS::AppSync::TypeDefinitionFormat | ::String), "format", converter: AWS::AppSync::Converters::TypeDefinitionFormat, ignore_serialize: true, required: true, http: {location: :query, wire: "format"}

    define_shape_methods
  end

  class GetTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `Type` object.
    member type_ : AWS::AppSync::Type, "type"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppSync::GraphQLApiIntrospectionConfig, GraphQLApiIntrospectionConfig,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppSync::GraphQLApiType, GraphQLApiType,
    {Graphql, "GRAPHQL", ""},
    {Merged, "MERGED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppSync::GraphQLApiVisibility, GraphQLApiVisibility,
    {Global, "GLOBAL", ""},
    {Private, "PRIVATE", ""},
  )

  struct GraphQLSchemaExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The GraphQL schema is not valid.
  class GraphQLSchemaException < ServiceError
    json_error GraphQLSchemaExceptionPayload, message: message, message_key: "message"
  end

  # Describes a GraphQL API.
  class GraphqlApi
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The API name.
    member name : ::String, "name"

    # The API ID.
    member api_id : ::String, "apiId"

    # The authentication type.
    member authentication_type : (AWS::AppSync::AuthenticationType | ::String), "authenticationType", converter: AWS::AppSync::Converters::AuthenticationType

    # The Amazon CloudWatch Logs configuration.
    member log_config : AWS::AppSync::LogConfig, "logConfig"

    # The Amazon Cognito user pool configuration.
    member user_pool_config : AWS::AppSync::UserPoolConfig, "userPoolConfig"

    # The OpenID Connect configuration.
    member open_id_connect_config : AWS::AppSync::OpenIDConnectConfig, "openIDConnectConfig"

    # The Amazon Resource Name (ARN).
    member arn : ::String, "arn"

    # The URIs.
    member uris : ::Hash(::String, ::String), "uris"

    # The tags.
    member tags : ::Hash(::String, ::String), "tags"

    # A list of additional authentication providers for the `GraphqlApi`
    # API.
    member additional_authentication_providers : ::Array(AWS::AppSync::AdditionalAuthenticationProvider), "additionalAuthenticationProviders"

    # A flag indicating whether to use X-Ray tracing for this `GraphqlApi`.
    member xray_enabled : ::Bool, "xrayEnabled", default: false

    # The ARN of the WAF access control list (ACL) associated with this
    # `GraphqlApi`, if one exists.
    member waf_web_acl_arn : ::String, "wafWebAclArn"

    # Configuration for Lambda function authorization.
    member lambda_authorizer_config : AWS::AppSync::LambdaAuthorizerConfig, "lambdaAuthorizerConfig"

    # The DNS records for the API.
    member dns : ::Hash(::String, ::String), "dns"

    # Sets the value of the GraphQL API to public (`GLOBAL`) or private
    # (`PRIVATE`). If no value is provided, the visibility will be set to
    # `GLOBAL` by default. This value cannot be changed once the API has
    # been created.
    member visibility : (AWS::AppSync::GraphQLApiVisibility | ::String), "visibility", converter: AWS::AppSync::Converters::GraphQLApiVisibility

    # The value that indicates whether the GraphQL API is a standard API
    # (`GRAPHQL`) or merged API (`MERGED`).
    member api_type : (AWS::AppSync::GraphQLApiType | ::String), "apiType", converter: AWS::AppSync::Converters::GraphQLApiType

    # The Identity and Access Management service role ARN for a merged API.
    # The AppSync service assumes this role on behalf of the Merged API to
    # validate access to source APIs at runtime and to prompt the
    # `AUTO_MERGE` to update the merged API endpoint with the source API
    # changes automatically.
    member merged_api_execution_role_arn : ::String, "mergedApiExecutionRoleArn"

    # The account owner of the GraphQL API.
    member owner : ::String, "owner"

    # The owner contact information for an API resource.
    #
    # This field accepts any string input with a length of 0 - 256
    # characters.
    member owner_contact : ::String, "ownerContact"

    # Sets the value of the GraphQL API to enable (`ENABLED`) or disable
    # (`DISABLED`) introspection. If no value is provided, the introspection
    # configuration will be set to `ENABLED` by default. This field will
    # produce an error if the operation attempts to use the introspection
    # feature while this field is disabled.
    #
    # For more information about introspection, see [GraphQL
    # introspection](https://graphql.org/learn/introspection/).
    member introspection_config : (AWS::AppSync::GraphQLApiIntrospectionConfig | ::String), "introspectionConfig", converter: AWS::AppSync::Converters::GraphQLApiIntrospectionConfig

    # The maximum depth a query can have in a single request. Depth refers
    # to the amount of nested levels allowed in the body of query. The
    # default value is `0` (or unspecified), which indicates there's no
    # depth limit. If you set a limit, it can be between `1` and `75` nested
    # levels. This field will produce a limit error if the operation falls
    # out of bounds.
    #
    # Note that fields can still be set to nullable or non-nullable. If a
    # non-nullable field produces an error, the error will be thrown upwards
    # to the first nullable field available.
    member query_depth_limit : ::Int32, "queryDepthLimit", default: 0

    # The maximum number of resolvers that can be invoked in a single
    # request. The default value is `0` (or unspecified), which will set the
    # limit to `10000`. When specified, the limit value can be between `1`
    # and `10000`. This field will produce a limit error if the operation
    # falls out of bounds.
    member resolver_count_limit : ::Int32, "resolverCountLimit", default: 0

    # The `enhancedMetricsConfig` object.
    member enhanced_metrics_config : AWS::AppSync::EnhancedMetricsConfig, "enhancedMetricsConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppSync::HandlerBehavior, HandlerBehavior,
    {Code, "CODE", ""},
    {Direct, "DIRECT", ""},
  )

  # The configuration for a handler.
  class HandlerConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The behavior for the handler.
    member behavior : (AWS::AppSync::HandlerBehavior | ::String), "behavior", converter: AWS::AppSync::Converters::HandlerBehavior, required: true

    # **Required.**
    # The integration data source configuration for the handler.
    member integration : AWS::AppSync::Integration, "integration", required: true

    define_shape_methods
  end

  # The configuration for the `OnPublish` and `OnSubscribe` handlers.
  class HandlerConfigs
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The configuration for the `OnPublish` handler.
    member on_publish : AWS::AppSync::HandlerConfig, "onPublish"

    # The configuration for the `OnSubscribe` handler.
    member on_subscribe : AWS::AppSync::HandlerConfig, "onSubscribe"

    define_shape_methods
  end

  # Describes an HTTP data source configuration.
  class HttpDataSourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The HTTP URL endpoint. You can specify either the domain name or IP,
    # and port combination, and the URL scheme must be HTTP or HTTPS. If you
    # don't specify the port, AppSync uses the default port 80 for the HTTP
    # endpoint and port 443 for HTTPS endpoints.
    member endpoint : ::String, "endpoint"

    # The authorization configuration in case the HTTP endpoint requires
    # authorization.
    member authorization_config : AWS::AppSync::AuthorizationConfig, "authorizationConfig"

    define_shape_methods
  end

  # The integration data source configuration for the handler.
  class Integration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the data source that has been configured on the
    # API.
    member data_source_name : ::String, "dataSourceName", required: true

    # The configuration for a Lambda data source.
    member lambda_config : AWS::AppSync::LambdaConfig, "lambdaConfig"

    define_shape_methods
  end

  struct InternalFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An internal AppSync error occurred. Try your request again.
  class InternalFailureException < ServiceError
    json_error InternalFailureExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AppSync::InvokeType, InvokeType,
    {RequestResponse, "REQUEST_RESPONSE", ""},
    {Event, "EVENT", ""},
  )

  # A `LambdaAuthorizerConfig` specifies how to authorize AppSync API access
  # when using the `AWS_LAMBDA` authorizer mode. Be aware that an AppSync
  # API can have only one Lambda authorizer configured at a time.
  class LambdaAuthorizerConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Lambda function to be called for
    # authorization. This can be a standard Lambda ARN, a version ARN
    # (`.../v3`), or an alias ARN.
    #
    # **Note**: This Lambda function must have the following resource-based
    # policy assigned to it. When configuring Lambda authorizers in the
    # console, this is done for you. To use the Command Line Interface
    # (CLI), run the following:
    #
    # `aws lambda add-permission --function-name
    # "arn:aws:lambda:us-east-2:111122223333:function:my-function"
    # --statement-id "appsync" --principal appsync.amazonaws.com --action
    # lambda:InvokeFunction`
    member authorizer_uri : ::String, "authorizerUri", required: true

    # The number of seconds a response should be cached for. The default is
    # 0 seconds, which disables caching. If you don't specify a value for
    # `authorizerResultTtlInSeconds`, the default value is used. The maximum
    # value is one hour (3600 seconds). The Lambda function can override
    # this by returning a `ttlOverride` key in its response.
    member authorizer_result_ttl_in_seconds : ::Int32, "authorizerResultTtlInSeconds", default: 0

    # A regular expression for validation of tokens before the Lambda
    # function is called.
    member identity_validation_expression : ::String, "identityValidationExpression"

    define_shape_methods
  end

  # The configuration for a Lambda data source.
  class LambdaConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The invocation type for a Lambda data source.
    member invoke_type : (AWS::AppSync::InvokeType | ::String), "invokeType", converter: AWS::AppSync::Converters::InvokeType

    define_shape_methods
  end

  # The `LambdaConflictHandlerConfig` object when configuring `LAMBDA` as
  # the Conflict Handler.
  class LambdaConflictHandlerConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) for the Lambda function to use as the
    # Conflict Handler.
    member lambda_conflict_handler_arn : ::String, "lambdaConflictHandlerArn"

    define_shape_methods
  end

  # Describes an Lambda data source configuration.
  class LambdaDataSourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for the Lambda function.
    member lambda_function_arn : ::String, "lambdaFunctionArn", required: true

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request exceeded a limit. Try your request again.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class ListApiKeysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # An identifier that was returned from the previous call to this
    # operation, which you can use to return the next set of items in the
    # list.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that you want the request to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListApiKeysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ApiKey` objects.
    member api_keys : ::Array(AWS::AppSync::ApiKey), "apiKeys"

    # An identifier to pass in the next request to this operation to return
    # the next set of items in the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListApisRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An identifier that was returned from the previous call to this
    # operation, which you can use to return the next set of items in the
    # list.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that you want the request to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListApisResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `Api` objects.
    member apis : ::Array(AWS::AppSync::Api), "apis"

    # An identifier that was returned from the previous call to this
    # operation, which you can use to return the next set of items in the
    # list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListChannelNamespacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `Api` ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # An identifier that was returned from the previous call to this
    # operation, which you can use to return the next set of items in the
    # list.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that you want the request to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListChannelNamespacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChannelNamespace` objects.
    member channel_namespaces : ::Array(AWS::AppSync::ChannelNamespace), "channelNamespaces"

    # An identifier that was returned from the previous call to this
    # operation, which you can use to return the next set of items in the
    # list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDataSourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # An identifier that was returned from the previous call to this
    # operation, which you can use to return the next set of items in the
    # list.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that you want the request to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListDataSourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `DataSource` objects.
    member data_sources : ::Array(AWS::AppSync::DataSource), "dataSources"

    # An identifier to pass in the next request to this operation to return
    # the next set of items in the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDomainNamesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An identifier that was returned from the previous call to this
    # operation, which you can use to return the next set of items in the
    # list.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that you want the request to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListDomainNamesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists configurations for multiple domain names.
    member domain_name_configs : ::Array(AWS::AppSync::DomainNameConfig), "domainNameConfigs"

    # An identifier that was returned from the previous call to this
    # operation, which you can use to return the next set of items in the
    # list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFunctionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The GraphQL API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # An identifier that was returned from the previous call to this
    # operation, which you can use to return the next set of items in the
    # list.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that you want the request to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListFunctionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `Function` objects.
    member functions : ::Array(AWS::AppSync::FunctionConfiguration), "functions"

    # An identifier that was returned from the previous call to this
    # operation, which you can use to return the next set of items in the
    # list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListGraphqlApisRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An identifier that was returned from the previous call to this
    # operation, which you can use to return the next set of items in the
    # list.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that you want the request to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The value that indicates whether the GraphQL API is a standard API
    # (`GRAPHQL`) or merged API (`MERGED`).
    member api_type : (AWS::AppSync::GraphQLApiType | ::String), "apiType", converter: AWS::AppSync::Converters::GraphQLApiType, ignore_serialize: true, http: {location: :query, wire: "apiType"}

    # The account owner of the GraphQL API.
    member owner : (AWS::AppSync::Ownership | ::String), "owner", converter: AWS::AppSync::Converters::Ownership, ignore_serialize: true, http: {location: :query, wire: "owner"}

    define_shape_methods
  end

  class ListGraphqlApisResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `GraphqlApi` objects.
    member graphql_apis : ::Array(AWS::AppSync::GraphqlApi), "graphqlApis"

    # An identifier to pass in the next request to this operation to return
    # the next set of items in the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListResolversByFunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The function ID.
    member function_id : ::String, "functionId", ignore_serialize: true, required: true, http: {location: :label, wire: "functionId"}

    # An identifier that was returned from the previous call to this
    # operation, which you can use to return the next set of items in the
    # list.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that you want the request to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListResolversByFunctionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of resolvers.
    member resolvers : ::Array(AWS::AppSync::Resolver), "resolvers"

    # An identifier that you can use to return the next set of items in the
    # list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListResolversRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The type name.
    member type_name : ::String, "typeName", ignore_serialize: true, required: true, http: {location: :label, wire: "typeName"}

    # An identifier that was returned from the previous call to this
    # operation, which you can use to return the next set of items in the
    # list.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that you want the request to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListResolversResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `Resolver` objects.
    member resolvers : ::Array(AWS::AppSync::Resolver), "resolvers"

    # An identifier to pass in the next request to this operation to return
    # the next set of items in the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSourceApiAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # An identifier that was returned from the previous call to this
    # operation, which you can use to return the next set of items in the
    # list.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that you want the request to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListSourceApiAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `SourceApiAssociationSummary` object data.
    member source_api_association_summaries : ::Array(AWS::AppSync::SourceApiAssociationSummary), "sourceApiAssociationSummaries"

    # An identifier that was returned from the previous call to this
    # operation, which you can use to return the next set of items in the
    # list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `GraphqlApi` Amazon Resource Name (ARN).
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A `TagMap` object.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListTypesByAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the AppSync Merged API. This is generated by the
    # AppSync service. In most cases, Merged APIs (especially in your
    # account) only require the API ID value or ARN of the merged API.
    # However, Merged APIs in other accounts (cross-account use cases)
    # strictly require the full resource ARN of the merged API.
    member merged_api_identifier : ::String, "mergedApiIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "mergedApiIdentifier"}

    # **Required.**
    # The ID generated by the AppSync service for the source API
    # association.
    member association_id : ::String, "associationId", ignore_serialize: true, required: true, http: {location: :label, wire: "associationId"}

    # **Required.**
    # The format type.
    member format : (AWS::AppSync::TypeDefinitionFormat | ::String), "format", converter: AWS::AppSync::Converters::TypeDefinitionFormat, ignore_serialize: true, required: true, http: {location: :query, wire: "format"}

    # An identifier that was returned from the previous call to this
    # operation, which you can use to return the next set of items in the
    # list.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that you want the request to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListTypesByAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `Type` objects.
    member types : ::Array(AWS::AppSync::Type), "types"

    # An identifier that was returned from the previous call to this
    # operation, which you can use to return the next set of items in the
    # list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The type format: SDL or JSON.
    member format : (AWS::AppSync::TypeDefinitionFormat | ::String), "format", converter: AWS::AppSync::Converters::TypeDefinitionFormat, ignore_serialize: true, required: true, http: {location: :query, wire: "format"}

    # An identifier that was returned from the previous call to this
    # operation, which you can use to return the next set of items in the
    # list.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that you want the request to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `Type` objects.
    member types : ::Array(AWS::AppSync::Type), "types"

    # An identifier to pass in the next request to this operation to return
    # the next set of items in the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The Amazon CloudWatch Logs configuration.
  class LogConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The field logging level. Values can be NONE, ERROR, or ALL.
    #
    # - **NONE**: No field-level logs are captured.
    # - **ERROR**: Logs the following information only for the fields that
    #   are in error: The error section in the server response.
    # - Field-level errors.
    # - The generated request/response functions that got resolved for error
    #   fields.
    #
    # **ALL**: The following information is logged for all fields in the
    # query:
    #
    # - Field-level tracing information.
    # - The generated request/response functions that got resolved for each
    #   field.
    member field_log_level : (AWS::AppSync::FieldLogLevel | ::String), "fieldLogLevel", converter: AWS::AppSync::Converters::FieldLogLevel, required: true

    # **Required.**
    # The service role that AppSync assumes to publish to CloudWatch logs in
    # your account.
    member cloud_watch_logs_role_arn : ::String, "cloudWatchLogsRoleArn", required: true

    # Set to TRUE to exclude sections that contain information such as
    # headers, context, and evaluated mapping templates, regardless of
    # logging level.
    member exclude_verbose_content : ::Bool, "excludeVerboseContent", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppSync::MergeType, MergeType,
    {ManualMerge, "MANUAL_MERGE", ""},
    {AutoMerge, "AUTO_MERGE", ""},
  )

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource specified in the request was not found. Check the resource,
  # and then try again.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Describes an OpenID Connect (OIDC) configuration.
  class OpenIDConnectConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The issuer for the OIDC configuration. The issuer returned by
    # discovery must exactly match the value of `iss` in the ID token.
    member issuer : ::String, "issuer", required: true

    # The client identifier of the relying party at the OpenID identity
    # provider. This identifier is typically obtained when the relying party
    # is registered with the OpenID identity provider. You can specify a
    # regular expression so that AppSync can validate against multiple
    # client identifiers at a time.
    member client_id : ::String, "clientId"

    # The number of milliseconds that a token is valid after it's issued to
    # a user.
    member iat_ttl : ::Int64, "iatTTL", default: 0_i64

    # The number of milliseconds that a token is valid after being
    # authenticated.
    member auth_ttl : ::Int64, "authTTL", default: 0_i64

    define_shape_methods
  end

  # Describes an OpenSearch data source configuration.
  class OpenSearchServiceDataSourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The endpoint.
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    # The Amazon Web Services Region.
    member aws_region : ::String, "awsRegion", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppSync::OperationLevelMetricsConfig, OperationLevelMetricsConfig,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppSync::OutputType, OutputType,
    {Sdl, "SDL", ""},
    {Json, "JSON", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppSync::Ownership, Ownership,
    {CurrentAccount, "CURRENT_ACCOUNT", ""},
    {OtherAccounts, "OTHER_ACCOUNTS", ""},
  )

  # The pipeline configuration for a resolver of kind `PIPELINE`.
  class PipelineConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of `Function` objects.
    member functions : ::Array(::String), "functions"

    define_shape_methods
  end

  class PutGraphqlApiEnvironmentVariablesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the API to which the environmental variable list will be
    # written.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The list of environmental variables to add to the API.
    #
    # When creating an environmental variable key-value pair, it must follow
    # the additional constraints below:
    #
    # - Keys must begin with a letter.
    # - Keys must be at least two characters long.
    # - Keys can only contain letters, numbers, and the underscore character
    #   (_).
    # - Values can be up to 512 characters long.
    # - You can configure up to 50 key-value pairs in a GraphQL API.
    #
    # You can create a list of environmental variables by adding it to the
    # `environmentVariables` payload as a list in the format
    # `{"key1":"value1","key2":"value2", …}`. Note that each call of the
    # `PutGraphqlApiEnvironmentVariables` action will result in the
    # overwriting of the existing environmental variable list of that API.
    # This means the existing environmental variables will be lost. To avoid
    # this, you must include all existing and new environmental variables in
    # the list each time you call this action.
    member environment_variables : ::Hash(::String, ::String), "environmentVariables", required: true

    define_shape_methods
  end

  class PutGraphqlApiEnvironmentVariablesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The payload containing each environmental variable in the `"key" :
    # "value"` format.
    member environment_variables : ::Hash(::String, ::String), "environmentVariables"

    define_shape_methods
  end

  # Contains the metadata required to introspect the RDS cluster.
  class RdsDataApiConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource ARN of the RDS cluster.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The secret's ARN that was obtained from Secrets Manager. A secret
    # consists of secret information, the secret value, plus metadata about
    # the secret. A secret value can be a string or binary. It typically
    # includes the ARN, secret name and description, policies, tags,
    # encryption key from the Key Management Service, and key rotation data.
    member secret_arn : ::String, "secretArn", required: true

    # **Required.**
    # The name of the database in the cluster.
    member database_name : ::String, "databaseName", required: true

    define_shape_methods
  end

  # The Amazon Relational Database Service (Amazon RDS) HTTP endpoint
  # configuration.
  class RdsHttpEndpointConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon Web Services Region for Amazon RDS HTTP endpoint.
    member aws_region : ::String, "awsRegion"

    # Amazon RDS cluster Amazon Resource Name (ARN).
    member db_cluster_identifier : ::String, "dbClusterIdentifier"

    # Logical database name.
    member database_name : ::String, "databaseName"

    # Logical schema name.
    member schema : ::String, "schema"

    # Amazon Web Services secret store Amazon Resource Name (ARN) for
    # database credentials.
    member aws_secret_store_arn : ::String, "awsSecretStoreArn"

    define_shape_methods
  end

  # Describes a relational database data source configuration.
  class RelationalDatabaseDataSourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Source type for the relational database.
    #
    # - **RDS_HTTP_ENDPOINT**: The relational database source type is an
    #   Amazon Relational Database Service (Amazon RDS) HTTP endpoint.
    member relational_database_source_type : (AWS::AppSync::RelationalDatabaseSourceType | ::String), "relationalDatabaseSourceType", converter: AWS::AppSync::Converters::RelationalDatabaseSourceType

    # Amazon RDS HTTP endpoint settings.
    member rds_http_endpoint_config : AWS::AppSync::RdsHttpEndpointConfig, "rdsHttpEndpointConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppSync::RelationalDatabaseSourceType, RelationalDatabaseSourceType,
    {RdsHttpEndpoint, "RDS_HTTP_ENDPOINT", ""},
  )

  # Describes a resolver.
  class Resolver
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resolver type name.
    member type_name : ::String, "typeName"

    # The resolver field name.
    member field_name : ::String, "fieldName"

    # The resolver data source name.
    member data_source_name : ::String, "dataSourceName"

    # The resolver Amazon Resource Name (ARN).
    member resolver_arn : ::String, "resolverArn"

    # The request mapping template.
    member request_mapping_template : ::String, "requestMappingTemplate"

    # The response mapping template.
    member response_mapping_template : ::String, "responseMappingTemplate"

    # The resolver type.
    #
    # - **UNIT**: A UNIT resolver type. A UNIT resolver is the default
    #   resolver type. You can use a UNIT resolver to run a GraphQL query
    #   against a single data source.
    # - **PIPELINE**: A PIPELINE resolver type. You can use a PIPELINE
    #   resolver to invoke a series of `Function` objects in a serial
    #   manner. You can use a pipeline resolver to run a GraphQL query
    #   against multiple data sources.
    member kind : (AWS::AppSync::ResolverKind | ::String), "kind", converter: AWS::AppSync::Converters::ResolverKind

    # The `PipelineConfig`.
    member pipeline_config : AWS::AppSync::PipelineConfig, "pipelineConfig"

    # The `SyncConfig` for a resolver attached to a versioned data source.
    member sync_config : AWS::AppSync::SyncConfig, "syncConfig"

    # The caching configuration for the resolver.
    member caching_config : AWS::AppSync::CachingConfig, "cachingConfig"

    # The maximum batching size for a resolver.
    member max_batch_size : ::Int32, "maxBatchSize", default: 0

    member runtime : AWS::AppSync::AppSyncRuntime, "runtime"

    # The `resolver` code that contains the request and response functions.
    # When code is used, the `runtime` is required. The `runtime` value must
    # be `APPSYNC_JS`.
    member code : ::String, "code"

    # Enables or disables enhanced resolver metrics for specified resolvers.
    # Note that `metricsConfig` won't be used unless the
    # `resolverLevelMetricsBehavior` value is set to `PER_RESOLVER_METRICS`.
    # If the `resolverLevelMetricsBehavior` is set to
    # `FULL_REQUEST_RESOLVER_METRICS` instead, `metricsConfig` will be
    # ignored. However, you can still set its value.
    #
    # `metricsConfig` can be `ENABLED` or `DISABLED`.
    member metrics_config : (AWS::AppSync::ResolverLevelMetricsConfig | ::String), "metricsConfig", converter: AWS::AppSync::Converters::ResolverLevelMetricsConfig

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppSync::ResolverKind, ResolverKind,
    {Unit, "UNIT", ""},
    {Pipeline, "PIPELINE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppSync::ResolverLevelMetricsBehavior, ResolverLevelMetricsBehavior,
    {FullRequestResolverMetrics, "FULL_REQUEST_RESOLVER_METRICS", ""},
    {PerResolverMetrics, "PER_RESOLVER_METRICS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppSync::ResolverLevelMetricsConfig, ResolverLevelMetricsConfig,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppSync::RuntimeName, RuntimeName,
    {AppsyncJs, "APPSYNC_JS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppSync::SchemaStatus, SchemaStatus,
    {Processing, "PROCESSING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
    {Success, "SUCCESS", ""},
    {NotApplicable, "NOT_APPLICABLE", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The operation exceeded the service quota for this resource.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Describes the configuration of a source API. A source API is a GraphQL
  # API that is linked to a merged API. There can be multiple source APIs
  # attached to each merged API. When linked to a merged API, the source
  # API's schema, data sources, and resolvers will be combined with other
  # linked source API data to form a new, singular API.
  #
  # Source APIs can originate from your account or from other accounts via
  # Amazon Web Services Resource Access Manager. For more information about
  # sharing resources from other accounts, see [What is Amazon Web Services
  # Resource Access
  # Manager?](https://docs.aws.amazon.com/ram/latest/userguide/what-is.html)
  # in the *Amazon Web Services Resource Access Manager* guide.
  class SourceApiAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID generated by the AppSync service for the source API
    # association.
    member association_id : ::String, "associationId"

    # The Amazon Resource Name (ARN) of the source API association.
    member association_arn : ::String, "associationArn"

    # The ID of the AppSync source API.
    member source_api_id : ::String, "sourceApiId"

    # The Amazon Resource Name (ARN) of the AppSync source API.
    member source_api_arn : ::String, "sourceApiArn"

    # The Amazon Resource Name (ARN) of the AppSync Merged API.
    member merged_api_arn : ::String, "mergedApiArn"

    # The ID of the AppSync Merged API.
    member merged_api_id : ::String, "mergedApiId"

    # The description field.
    member description : ::String, "description"

    # The `SourceApiAssociationConfig` object data.
    member source_api_association_config : AWS::AppSync::SourceApiAssociationConfig, "sourceApiAssociationConfig"

    # The state of the source API association.
    member source_api_association_status : (AWS::AppSync::SourceApiAssociationStatus | ::String), "sourceApiAssociationStatus", converter: AWS::AppSync::Converters::SourceApiAssociationStatus

    # The detailed message related to the current state of the source API
    # association.
    member source_api_association_status_detail : ::String, "sourceApiAssociationStatusDetail"

    # The datetime value of the last successful merge of the source API
    # association. The result will be in UTC format and your local time
    # zone.
    member last_successful_merge_date : ::Time, "lastSuccessfulMergeDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Describes properties used to specify configurations related to a source
  # API.
  class SourceApiAssociationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The property that indicates which merging option is enabled in the
    # source API association.
    #
    # Valid merge types are `MANUAL_MERGE` (default) and `AUTO_MERGE`.
    # Manual merges are the default behavior and require the user to trigger
    # any changes from the source APIs to the merged API manually. Auto
    # merges subscribe the merged API to the changes performed on the source
    # APIs so that any change in the source APIs are also made to the merged
    # API. Auto merges use `MergedApiExecutionRoleArn` to perform merge
    # operations.
    member merge_type : (AWS::AppSync::MergeType | ::String), "mergeType", converter: AWS::AppSync::Converters::MergeType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppSync::SourceApiAssociationStatus, SourceApiAssociationStatus,
    {MergeScheduled, "MERGE_SCHEDULED", ""},
    {MergeFailed, "MERGE_FAILED", ""},
    {MergeSuccess, "MERGE_SUCCESS", ""},
    {MergeInProgress, "MERGE_IN_PROGRESS", ""},
    {AutoMergeScheduleFailed, "AUTO_MERGE_SCHEDULE_FAILED", ""},
    {DeletionScheduled, "DELETION_SCHEDULED", ""},
    {DeletionInProgress, "DELETION_IN_PROGRESS", ""},
    {DeletionFailed, "DELETION_FAILED", ""},
  )

  # Describes the ARNs and IDs of associations, Merged APIs, and source
  # APIs.
  class SourceApiAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID generated by the AppSync service for the source API
    # association.
    member association_id : ::String, "associationId"

    # The Amazon Resource Name (ARN) of the source API association.
    member association_arn : ::String, "associationArn"

    # The ID of the AppSync source API.
    member source_api_id : ::String, "sourceApiId"

    # The Amazon Resource Name (ARN) of the AppSync Source API.
    member source_api_arn : ::String, "sourceApiArn"

    # The ID of the AppSync Merged API.
    member merged_api_id : ::String, "mergedApiId"

    # The Amazon Resource Name (ARN) of the AppSync Merged API.
    member merged_api_arn : ::String, "mergedApiArn"

    # The description field.
    member description : ::String, "description"

    define_shape_methods
  end

  class StartDataSourceIntrospectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The `rdsDataApiConfig` object data.
    member rds_data_api_config : AWS::AppSync::RdsDataApiConfig, "rdsDataApiConfig"

    define_shape_methods
  end

  class StartDataSourceIntrospectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The introspection ID. Each introspection contains a unique ID that can
    # be used to reference the instrospection record.
    member introspection_id : ::String, "introspectionId"

    # The status of the introspection during creation. By default, when a
    # new instrospection has been created, the status will be set to
    # `PROCESSING`. Once the operation has been completed, the status will
    # change to `SUCCESS` or `FAILED` depending on how the data was parsed.
    # A `FAILED` operation will return an error and its details as an
    # `introspectionStatusDetail`.
    member introspection_status : (AWS::AppSync::DataSourceIntrospectionStatus | ::String), "introspectionStatus", converter: AWS::AppSync::Converters::DataSourceIntrospectionStatus

    # The error detail field. When a `FAILED` `introspectionStatus` is
    # returned, the `introspectionStatusDetail` will also return the exact
    # error that was generated during the operation.
    member introspection_status_detail : ::String, "introspectionStatusDetail"

    define_shape_methods
  end

  class StartSchemaCreationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The schema definition, in GraphQL schema language format.
    member definition : ::Bytes, "definition", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods
  end

  class StartSchemaCreationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current state of the schema (PROCESSING, FAILED, SUCCESS, or
    # NOT_APPLICABLE). When the schema is in the ACTIVE state, you can add
    # data.
    member status : (AWS::AppSync::SchemaStatus | ::String), "status", converter: AWS::AppSync::Converters::SchemaStatus

    define_shape_methods
  end

  class StartSchemaMergeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID generated by the AppSync service for the source API
    # association.
    member association_id : ::String, "associationId", ignore_serialize: true, required: true, http: {location: :label, wire: "associationId"}

    # **Required.**
    # The identifier of the AppSync Merged API. This is generated by the
    # AppSync service. In most cases, Merged APIs (especially in your
    # account) only require the API ID value or ARN of the merged API.
    # However, Merged APIs in other accounts (cross-account use cases)
    # strictly require the full resource ARN of the merged API.
    member merged_api_identifier : ::String, "mergedApiIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "mergedApiIdentifier"}

    define_shape_methods
  end

  class StartSchemaMergeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state of the source API association.
    member source_api_association_status : (AWS::AppSync::SourceApiAssociationStatus | ::String), "sourceApiAssociationStatus", converter: AWS::AppSync::Converters::SourceApiAssociationStatus

    define_shape_methods
  end

  # Describes a Sync configuration for a resolver.
  #
  # Specifies which Conflict Detection strategy and Resolution strategy to
  # use when the resolver is invoked.
  class SyncConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Conflict Resolution strategy to perform in the event of a
    # conflict.
    #
    # - **OPTIMISTIC_CONCURRENCY**: Resolve conflicts by rejecting mutations
    #   when versions don't match the latest version at the server.
    # - **AUTOMERGE**: Resolve conflicts with the Automerge conflict
    #   resolution strategy.
    # - **LAMBDA**: Resolve conflicts with an Lambda function supplied in
    #   the `LambdaConflictHandlerConfig`.
    member conflict_handler : (AWS::AppSync::ConflictHandlerType | ::String), "conflictHandler", converter: AWS::AppSync::Converters::ConflictHandlerType

    # The Conflict Detection strategy to use.
    #
    # - **VERSION**: Detect conflicts based on object versions for this
    #   resolver.
    # - **NONE**: Do not detect conflicts when invoking this resolver.
    member conflict_detection : (AWS::AppSync::ConflictDetectionType | ::String), "conflictDetection", converter: AWS::AppSync::Converters::ConflictDetectionType

    # The `LambdaConflictHandlerConfig` when configuring `LAMBDA` as the
    # Conflict Handler.
    member lambda_conflict_handler_config : AWS::AppSync::LambdaConflictHandlerConfig, "lambdaConflictHandlerConfig"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `GraphqlApi` Amazon Resource Name (ARN).
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A `TagMap` object.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Describes a type.
  class Type
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type name.
    member name : ::String, "name"

    # The type description.
    member description : ::String, "description"

    # The type Amazon Resource Name (ARN).
    member arn : ::String, "arn"

    # The type definition.
    member definition : ::String, "definition"

    # The type format: SDL or JSON.
    member format : (AWS::AppSync::TypeDefinitionFormat | ::String), "format", converter: AWS::AppSync::Converters::TypeDefinitionFormat

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppSync::TypeDefinitionFormat, TypeDefinitionFormat,
    {Sdl, "SDL", ""},
    {Json, "JSON", ""},
  )

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You aren't authorized to perform this operation.
  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `GraphqlApi` Amazon Resource Name (ARN).
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A list of `TagKey` objects.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents the input of a `UpdateApiCache` operation.
  class UpdateApiCacheRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The GraphQL API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # TTL in seconds for cache entries.
    #
    # Valid values are 1–3,600 seconds.
    member ttl : ::Int64, "ttl", required: true

    # **Required.**
    # Caching behavior.
    #
    # - **FULL_REQUEST_CACHING**: All requests from the same user are
    #   cached. Individual resolvers are automatically cached. All API calls
    #   will try to return responses from the cache.
    # - **PER_RESOLVER_CACHING**: Individual resolvers that you specify are
    #   cached.
    # - **OPERATION_LEVEL_CACHING**: Full requests are cached together and
    #   returned without executing resolvers.
    member api_caching_behavior : (AWS::AppSync::ApiCachingBehavior | ::String), "apiCachingBehavior", converter: AWS::AppSync::Converters::ApiCachingBehavior, required: true

    # **Required.**
    # The cache instance type. Valid values are
    #
    # - `SMALL`
    # - `MEDIUM`
    # - `LARGE`
    # - `XLARGE`
    # - `LARGE_2X`
    # - `LARGE_4X`
    # - `LARGE_8X` (not available in all regions)
    # - `LARGE_12X`
    #
    # Historically, instance types were identified by an EC2-style value. As
    # of July 2020, this is deprecated, and the generic identifiers above
    # should be used.
    #
    # The following legacy instance types are available, but their use is
    # discouraged:
    #
    # - **T2_SMALL**: A t2.small instance type.
    # - **T2_MEDIUM**: A t2.medium instance type.
    # - **R4_LARGE**: A r4.large instance type.
    # - **R4_XLARGE**: A r4.xlarge instance type.
    # - **R4_2XLARGE**: A r4.2xlarge instance type.
    # - **R4_4XLARGE**: A r4.4xlarge instance type.
    # - **R4_8XLARGE**: A r4.8xlarge instance type.
    member type_ : (AWS::AppSync::ApiCacheType | ::String), "type", converter: AWS::AppSync::Converters::ApiCacheType, required: true

    # Controls how cache health metrics will be emitted to CloudWatch. Cache
    # health metrics include:
    #
    # - NetworkBandwidthOutAllowanceExceeded: The network packets dropped
    #   because the throughput exceeded the aggregated bandwidth limit. This
    #   is useful for diagnosing bottlenecks in a cache configuration.
    # - EngineCPUUtilization: The CPU utilization (percentage) allocated to
    #   the Redis process. This is useful for diagnosing bottlenecks in a
    #   cache configuration.
    #
    # Metrics will be recorded by API ID. You can set the value to `ENABLED`
    # or `DISABLED`.
    member health_metrics_config : (AWS::AppSync::CacheHealthMetricsConfig | ::String), "healthMetricsConfig", converter: AWS::AppSync::Converters::CacheHealthMetricsConfig

    define_shape_methods
  end

  # Represents the output of a `UpdateApiCache` operation.
  class UpdateApiCacheResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ApiCache` object.
    member api_cache : AWS::AppSync::ApiCache, "apiCache"

    define_shape_methods
  end

  class UpdateApiKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID for the GraphQL API.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The API key ID.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # A description of the purpose of the API key.
    member description : ::String, "description"

    # From the update time, the time after which the API key expires. The
    # date is represented as seconds since the epoch. For more information,
    # see .
    member expires : ::Int64, "expires"

    define_shape_methods
  end

  class UpdateApiKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The API key.
    member api_key : AWS::AppSync::ApiKey, "apiKey"

    define_shape_methods
  end

  class UpdateApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `Api` ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The name of the Api.
    member name : ::String, "name", required: true

    # The owner contact information for the `Api`.
    member owner_contact : ::String, "ownerContact"

    # **Required.**
    # The new event configuration. This includes the default authorization
    # configuration for connecting, publishing, and subscribing to an Event
    # API.
    member event_config : AWS::AppSync::EventConfig, "eventConfig", required: true

    define_shape_methods
  end

  class UpdateApiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `Api` object.
    member api : AWS::AppSync::Api, "api"

    define_shape_methods
  end

  class UpdateChannelNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `Api` ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The name of the `ChannelNamespace`.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # The authorization mode to use for subscribing to messages on the
    # channel namespace. This configuration overrides the default `Api`
    # authorization configuration.
    member subscribe_auth_modes : ::Array(AWS::AppSync::AuthMode), "subscribeAuthModes"

    # The authorization mode to use for publishing messages on the channel
    # namespace. This configuration overrides the default `Api`
    # authorization configuration.
    member publish_auth_modes : ::Array(AWS::AppSync::AuthMode), "publishAuthModes"

    # The event handler functions that run custom business logic to process
    # published events and subscribe requests.
    member code_handlers : ::String, "codeHandlers"

    # The configuration for the `OnPublish` and `OnSubscribe` handlers.
    member handler_configs : AWS::AppSync::HandlerConfigs, "handlerConfigs"

    define_shape_methods
  end

  class UpdateChannelNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `ChannelNamespace` object.
    member channel_namespace : AWS::AppSync::ChannelNamespace, "channelNamespace"

    define_shape_methods
  end

  class UpdateDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The new name for the data source.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # The new description for the data source.
    member description : ::String, "description"

    # **Required.**
    # The new data source type.
    member type_ : (AWS::AppSync::DataSourceType | ::String), "type", converter: AWS::AppSync::Converters::DataSourceType, required: true

    # The new service role Amazon Resource Name (ARN) for the data source.
    member service_role_arn : ::String, "serviceRoleArn"

    # The new Amazon DynamoDB configuration.
    member dynamodb_config : AWS::AppSync::DynamodbDataSourceConfig, "dynamodbConfig"

    # The new Lambda configuration.
    member lambda_config : AWS::AppSync::LambdaDataSourceConfig, "lambdaConfig"

    # The new OpenSearch configuration.
    #
    # As of September 2021, Amazon Elasticsearch service is Amazon
    # OpenSearch Service. This configuration is deprecated. Instead, use
    # UpdateDataSourceRequest$openSearchServiceConfig to update an
    # OpenSearch data source.
    member elasticsearch_config : AWS::AppSync::ElasticsearchDataSourceConfig, "elasticsearchConfig"

    # The new OpenSearch configuration.
    member open_search_service_config : AWS::AppSync::OpenSearchServiceDataSourceConfig, "openSearchServiceConfig"

    # The new HTTP endpoint configuration.
    member http_config : AWS::AppSync::HttpDataSourceConfig, "httpConfig"

    # The new relational database configuration.
    member relational_database_config : AWS::AppSync::RelationalDatabaseDataSourceConfig, "relationalDatabaseConfig"

    # The new Amazon EventBridge settings.
    member event_bridge_config : AWS::AppSync::EventBridgeDataSourceConfig, "eventBridgeConfig"

    # Enables or disables enhanced data source metrics for specified data
    # sources. Note that `metricsConfig` won't be used unless the
    # `dataSourceLevelMetricsBehavior` value is set to
    # `PER_DATA_SOURCE_METRICS`. If the `dataSourceLevelMetricsBehavior` is
    # set to `FULL_REQUEST_DATA_SOURCE_METRICS` instead, `metricsConfig`
    # will be ignored. However, you can still set its value.
    #
    # `metricsConfig` can be `ENABLED` or `DISABLED`.
    member metrics_config : (AWS::AppSync::DataSourceLevelMetricsConfig | ::String), "metricsConfig", converter: AWS::AppSync::Converters::DataSourceLevelMetricsConfig

    define_shape_methods
  end

  class UpdateDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated `DataSource` object.
    member data_source : AWS::AppSync::DataSource, "dataSource"

    define_shape_methods
  end

  class UpdateDomainNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain name.
    member domain_name : ::String, "domainName", ignore_serialize: true, required: true, http: {location: :label, wire: "domainName"}

    # A description of the `DomainName`.
    member description : ::String, "description"

    define_shape_methods
  end

  class UpdateDomainNameResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration for the `DomainName`.
    member domain_name_config : AWS::AppSync::DomainNameConfig, "domainNameConfig"

    define_shape_methods
  end

  class UpdateFunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The GraphQL API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The `Function` name.
    member name : ::String, "name", required: true

    # The `Function` description.
    member description : ::String, "description"

    # **Required.**
    # The function ID.
    member function_id : ::String, "functionId", ignore_serialize: true, required: true, http: {location: :label, wire: "functionId"}

    # **Required.**
    # The `Function` `DataSource` name.
    member data_source_name : ::String, "dataSourceName", required: true

    # The `Function` request mapping template. Functions support only the
    # 2018-05-29 version of the request mapping template.
    member request_mapping_template : ::String, "requestMappingTemplate"

    # The `Function` request mapping template.
    member response_mapping_template : ::String, "responseMappingTemplate"

    # The `version` of the request mapping template. Currently, the
    # supported value is 2018-05-29. Note that when using VTL and mapping
    # templates, the `functionVersion` is required.
    member function_version : ::String, "functionVersion"

    member sync_config : AWS::AppSync::SyncConfig, "syncConfig"

    # The maximum batching size for a resolver.
    member max_batch_size : ::Int32, "maxBatchSize"

    member runtime : AWS::AppSync::AppSyncRuntime, "runtime"

    # The `function` code that contains the request and response functions.
    # When code is used, the `runtime` is required. The `runtime` value must
    # be `APPSYNC_JS`.
    member code : ::String, "code"

    define_shape_methods
  end

  class UpdateFunctionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `Function` object.
    member function_configuration : AWS::AppSync::FunctionConfiguration, "functionConfiguration"

    define_shape_methods
  end

  class UpdateGraphqlApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The new name for the `GraphqlApi` object.
    member name : ::String, "name", required: true

    # The Amazon CloudWatch Logs configuration for the `GraphqlApi` object.
    member log_config : AWS::AppSync::LogConfig, "logConfig"

    # **Required.**
    # The new authentication type for the `GraphqlApi` object.
    member authentication_type : (AWS::AppSync::AuthenticationType | ::String), "authenticationType", converter: AWS::AppSync::Converters::AuthenticationType, required: true

    # The new Amazon Cognito user pool configuration for the `~GraphqlApi`
    # object.
    member user_pool_config : AWS::AppSync::UserPoolConfig, "userPoolConfig"

    # The OpenID Connect configuration for the `GraphqlApi` object.
    member open_id_connect_config : AWS::AppSync::OpenIDConnectConfig, "openIDConnectConfig"

    # A list of additional authentication providers for the `GraphqlApi`
    # API.
    member additional_authentication_providers : ::Array(AWS::AppSync::AdditionalAuthenticationProvider), "additionalAuthenticationProviders"

    # A flag indicating whether to use X-Ray tracing for the `GraphqlApi`.
    member xray_enabled : ::Bool, "xrayEnabled"

    # Configuration for Lambda function authorization.
    member lambda_authorizer_config : AWS::AppSync::LambdaAuthorizerConfig, "lambdaAuthorizerConfig"

    # The Identity and Access Management service role ARN for a merged API.
    # The AppSync service assumes this role on behalf of the Merged API to
    # validate access to source APIs at runtime and to prompt the
    # `AUTO_MERGE` to update the merged API endpoint with the source API
    # changes automatically.
    member merged_api_execution_role_arn : ::String, "mergedApiExecutionRoleArn"

    # The owner contact information for an API resource.
    #
    # This field accepts any string input with a length of 0 - 256
    # characters.
    member owner_contact : ::String, "ownerContact"

    # Sets the value of the GraphQL API to enable (`ENABLED`) or disable
    # (`DISABLED`) introspection. If no value is provided, the introspection
    # configuration will be set to `ENABLED` by default. This field will
    # produce an error if the operation attempts to use the introspection
    # feature while this field is disabled.
    #
    # For more information about introspection, see [GraphQL
    # introspection](https://graphql.org/learn/introspection/).
    member introspection_config : (AWS::AppSync::GraphQLApiIntrospectionConfig | ::String), "introspectionConfig", converter: AWS::AppSync::Converters::GraphQLApiIntrospectionConfig

    # The maximum depth a query can have in a single request. Depth refers
    # to the amount of nested levels allowed in the body of query. The
    # default value is `0` (or unspecified), which indicates there's no
    # depth limit. If you set a limit, it can be between `1` and `75` nested
    # levels. This field will produce a limit error if the operation falls
    # out of bounds.
    #
    # Note that fields can still be set to nullable or non-nullable. If a
    # non-nullable field produces an error, the error will be thrown upwards
    # to the first nullable field available.
    member query_depth_limit : ::Int32, "queryDepthLimit"

    # The maximum number of resolvers that can be invoked in a single
    # request. The default value is `0` (or unspecified), which will set the
    # limit to `10000`. When specified, the limit value can be between `1`
    # and `10000`. This field will produce a limit error if the operation
    # falls out of bounds.
    member resolver_count_limit : ::Int32, "resolverCountLimit"

    # The `enhancedMetricsConfig` object.
    member enhanced_metrics_config : AWS::AppSync::EnhancedMetricsConfig, "enhancedMetricsConfig"

    define_shape_methods
  end

  class UpdateGraphqlApiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated `GraphqlApi` object.
    member graphql_api : AWS::AppSync::GraphqlApi, "graphqlApi"

    define_shape_methods
  end

  class UpdateResolverRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The new type name.
    member type_name : ::String, "typeName", ignore_serialize: true, required: true, http: {location: :label, wire: "typeName"}

    # **Required.**
    # The new field name.
    member field_name : ::String, "fieldName", ignore_serialize: true, required: true, http: {location: :label, wire: "fieldName"}

    # The new data source name.
    member data_source_name : ::String, "dataSourceName"

    # The new request mapping template.
    #
    # A resolver uses a request mapping template to convert a GraphQL
    # expression into a format that a data source can understand. Mapping
    # templates are written in Apache Velocity Template Language (VTL).
    #
    # VTL request mapping templates are optional when using an Lambda data
    # source. For all other data sources, VTL request and response mapping
    # templates are required.
    member request_mapping_template : ::String, "requestMappingTemplate"

    # The new response mapping template.
    member response_mapping_template : ::String, "responseMappingTemplate"

    # The resolver type.
    #
    # - **UNIT**: A UNIT resolver type. A UNIT resolver is the default
    #   resolver type. You can use a UNIT resolver to run a GraphQL query
    #   against a single data source.
    # - **PIPELINE**: A PIPELINE resolver type. You can use a PIPELINE
    #   resolver to invoke a series of `Function` objects in a serial
    #   manner. You can use a pipeline resolver to run a GraphQL query
    #   against multiple data sources.
    member kind : (AWS::AppSync::ResolverKind | ::String), "kind", converter: AWS::AppSync::Converters::ResolverKind

    # The `PipelineConfig`.
    member pipeline_config : AWS::AppSync::PipelineConfig, "pipelineConfig"

    # The `SyncConfig` for a resolver attached to a versioned data source.
    member sync_config : AWS::AppSync::SyncConfig, "syncConfig"

    # The caching configuration for the resolver.
    member caching_config : AWS::AppSync::CachingConfig, "cachingConfig"

    # The maximum batching size for a resolver.
    member max_batch_size : ::Int32, "maxBatchSize"

    member runtime : AWS::AppSync::AppSyncRuntime, "runtime"

    # The `resolver` code that contains the request and response functions.
    # When code is used, the `runtime` is required. The `runtime` value must
    # be `APPSYNC_JS`.
    member code : ::String, "code"

    # Enables or disables enhanced resolver metrics for specified resolvers.
    # Note that `metricsConfig` won't be used unless the
    # `resolverLevelMetricsBehavior` value is set to `PER_RESOLVER_METRICS`.
    # If the `resolverLevelMetricsBehavior` is set to
    # `FULL_REQUEST_RESOLVER_METRICS` instead, `metricsConfig` will be
    # ignored. However, you can still set its value.
    #
    # `metricsConfig` can be `ENABLED` or `DISABLED`.
    member metrics_config : (AWS::AppSync::ResolverLevelMetricsConfig | ::String), "metricsConfig", converter: AWS::AppSync::Converters::ResolverLevelMetricsConfig

    define_shape_methods
  end

  class UpdateResolverResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated `Resolver` object.
    member resolver : AWS::AppSync::Resolver, "resolver"

    define_shape_methods
  end

  class UpdateSourceApiAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID generated by the AppSync service for the source API
    # association.
    member association_id : ::String, "associationId", ignore_serialize: true, required: true, http: {location: :label, wire: "associationId"}

    # **Required.**
    # The identifier of the AppSync Merged API. This is generated by the
    # AppSync service. In most cases, Merged APIs (especially in your
    # account) only require the API ID value or ARN of the merged API.
    # However, Merged APIs in other accounts (cross-account use cases)
    # strictly require the full resource ARN of the merged API.
    member merged_api_identifier : ::String, "mergedApiIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "mergedApiIdentifier"}

    # The description field.
    member description : ::String, "description"

    # The `SourceApiAssociationConfig` object data.
    member source_api_association_config : AWS::AppSync::SourceApiAssociationConfig, "sourceApiAssociationConfig"

    define_shape_methods
  end

  class UpdateSourceApiAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `SourceApiAssociation` object data.
    member source_api_association : AWS::AppSync::SourceApiAssociation, "sourceApiAssociation"

    define_shape_methods
  end

  class UpdateTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API ID.
    member api_id : ::String, "apiId", ignore_serialize: true, required: true, http: {location: :label, wire: "apiId"}

    # **Required.**
    # The new type name.
    member type_name : ::String, "typeName", ignore_serialize: true, required: true, http: {location: :label, wire: "typeName"}

    # The new definition.
    member definition : ::String, "definition"

    # **Required.**
    # The new type format: SDL or JSON.
    member format : (AWS::AppSync::TypeDefinitionFormat | ::String), "format", converter: AWS::AppSync::Converters::TypeDefinitionFormat, required: true

    define_shape_methods
  end

  class UpdateTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated `Type` object.
    member type_ : AWS::AppSync::Type, "type"

    define_shape_methods
  end

  # Describes an Amazon Cognito user pool configuration.
  class UserPoolConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The user pool ID.
    member user_pool_id : ::String, "userPoolId", required: true

    # **Required.**
    # The Amazon Web Services Region in which the user pool was created.
    member aws_region : ::String, "awsRegion", required: true

    # **Required.**
    # The action that you want your GraphQL API to take when a request that
    # uses Amazon Cognito user pool authentication doesn't match the Amazon
    # Cognito user pool configuration.
    member default_action : (AWS::AppSync::DefaultAction | ::String), "defaultAction", converter: AWS::AppSync::Converters::DefaultAction, required: true

    # A regular expression for validating the incoming Amazon Cognito user
    # pool app client ID. If this value isn't set, no filtering is applied.
    member app_id_client_regex : ::String, "appIdClientRegex"

    define_shape_methods
  end
end
