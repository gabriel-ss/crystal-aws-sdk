require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::APIGateway
  ::AWS::Core.define_aws_enum(::AWS::APIGateway::AccessAssociationSourceType, AccessAssociationSourceType,
    {Vpce, "VPCE", ""},
  )

  # Access log settings, including the access log format and access log
  # destination ARN.
  class AccessLogSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A single line format of the access logs of data, as specified by
    # selected $context variables. The format must include at least
    # `$context.requestId`.
    member format : ::String, "format"

    # The Amazon Resource Name (ARN) of the CloudWatch Logs log group or
    # Kinesis Data Firehose delivery stream to receive access logs. If you
    # specify a Kinesis Data Firehose delivery stream, the stream name must
    # begin with `amazon-apigateway-`.
    member destination_arn : ::String, "destinationArn"

    define_shape_methods
  end

  # Represents an Amazon Web Services account that is associated with API
  # Gateway.
  class Account
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of an Amazon CloudWatch role for the current Account.
    member cloudwatch_role_arn : ::String, "cloudwatchRoleArn"

    # Specifies the API request limits configured for the current Account.
    member throttle_settings : AWS::APIGateway::ThrottleSettings, "throttleSettings"

    # A list of features supported for the account. When usage plans are
    # enabled, the features list will include an entry of `"UsagePlans"`.
    member features : ::Array(::String), "features"

    # The version of the API keys used for the account.
    member api_key_version : ::String, "apiKeyVersion"

    define_shape_methods
  end

  # A resource that can be distributed to callers for executing Method
  # resources that require an API key. API keys can be mapped to any Stage
  # on any RestApi, which indicates that the callers with the API key can
  # make requests to that stage.
  class ApiKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the API Key.
    member id : ::String, "id"

    # The value of the API Key.
    member value : ::String, "value"

    # The name of the API Key.
    member name : ::String, "name"

    # An Amazon Web Services Marketplace customer identifier, when
    # integrating with the Amazon Web Services SaaS Marketplace.
    member customer_id : ::String, "customerId"

    # The description of the API Key.
    member description : ::String, "description"

    # Specifies whether the API Key can be used by callers.
    member enabled : ::Bool, "enabled", default: false

    # The timestamp when the API Key was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the API Key was last updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::EpochSecondsConverter

    # A list of Stage resources that are associated with the ApiKey
    # resource.
    member stage_keys : ::Array(::String), "stageKeys"

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The identifier of an ApiKey used in a UsagePlan.
  class ApiKeyIds
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of all the ApiKey identifiers.
    member ids : ::Array(::String), "ids"

    # A list of warning messages.
    member warnings : ::Array(::String), "warnings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::APIGateway::ApiKeySourceType, ApiKeySourceType,
    {Header, "HEADER", ""},
    {Authorizer, "AUTHORIZER", ""},
  )

  # Represents a collection of API keys as represented by an ApiKeys
  # resource.
  class ApiKeys
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of warning messages logged during the import of API keys when
    # the `failOnWarnings` option is set to true.
    member warnings : ::Array(::String), "warnings"

    # The current page of elements from this collection.
    member items : ::Array(AWS::APIGateway::ApiKey), "item"

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::APIGateway::ApiKeysFormat, ApiKeysFormat,
    {Csv, "csv", ""},
  )

  # API stage name of the associated API stage in a usage plan.
  class ApiStage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # API Id of the associated API stage in a usage plan.
    member api_id : ::String, "apiId"

    # API stage name of the associated API stage in a usage plan.
    member stage : ::String, "stage"

    # Map containing method level throttling information for API stage in a
    # usage plan.
    member throttle : ::Hash(::String, AWS::APIGateway::ThrottleSettings), "throttle"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::APIGateway::ApiStatus, ApiStatus,
    {Updating, "UPDATING", ""},
    {Available, "AVAILABLE", ""},
    {Pending, "PENDING", ""},
    {Failed, "FAILED", ""},
  )

  # Represents an authorization layer for methods. If enabled on a method,
  # API Gateway will activate the authorizer when a client calls the method.
  class Authorizer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the authorizer resource.
    member id : ::String, "id"

    # The name of the authorizer.
    member name : ::String, "name"

    # The authorizer type. Valid values are `TOKEN` for a Lambda function
    # using a single authorization token submitted in a custom header,
    # `REQUEST` for a Lambda function using incoming request parameters,
    # `COGNITO_USER_POOLS` for using an Amazon Cognito user pool, and `JWT`
    # for using a native JWT authorizer with the trusted issuers, audiences,
    # and signing algorithms that you declare.
    member type_ : (AWS::APIGateway::AuthorizerType | ::String), "type", converter: AWS::APIGateway::Converters::AuthorizerType

    # A list of the Amazon Cognito user pool ARNs for the
    # `COGNITO_USER_POOLS` authorizer. Each element is of this format:
    # `arn:aws:cognito-idp:{region}:{account_id}:userpool/{user_pool_id}`.
    # For a `TOKEN` or `REQUEST` authorizer, this is not defined. This
    # property is not supported for `JWT` authorizers.
    member provider_ar_ns : ::Array(::String), "providerARNs"

    # Optional customer-defined field, used in OpenAPI imports and exports
    # without functional impact.
    member auth_type : ::String, "authType"

    # Specifies the authorizer's Uniform Resource Identifier (URI). For
    # `TOKEN` or `REQUEST` authorizers, this must be a well-formed Lambda
    # function URI, for example,
    # `arn:aws:apigateway:us-west-2:lambda:path/2015-03-31/functions/arn:aws:lambda:us-west-2:{account_id}:function:{lambda_function_name}/invocations`.
    # In general, the URI has this form
    # `arn:aws:apigateway:{region}:lambda:path/{service_api}`, where
    # `{region}` is the same as the region hosting the Lambda function,
    # `path` indicates that the remaining substring in the URI should be
    # treated as the path to the resource, including the initial `/`. For
    # Lambda functions, this is usually of the form
    # `/2015-03-31/functions/[FunctionARN]/invocations`. This property is
    # not supported for `JWT` authorizers.
    member authorizer_uri : ::String, "authorizerUri"

    # Specifies the required credentials as an IAM role for API Gateway to
    # invoke the authorizer. To specify an IAM role for API Gateway to
    # assume, use the role's Amazon Resource Name (ARN). To use
    # resource-based permissions on the Lambda function, specify null. This
    # property is not supported for `JWT` authorizers.
    member authorizer_credentials : ::String, "authorizerCredentials"

    # The identity source for which authorization is requested. For a
    # `TOKEN` or `COGNITO_USER_POOLS` authorizer, this is required and
    # specifies the request header mapping expression for the custom header
    # holding the authorization token submitted by the client. For example,
    # if the token header name is `Auth`, the header mapping expression is
    # `method.request.header.Auth`. For the `REQUEST` authorizer, this is
    # required when authorization caching is enabled. The value is a
    # comma-separated string of one or more mapping expressions of the
    # specified request parameters. For example, if an `Auth` header, a
    # `Name` query string parameter are defined as identity sources, this
    # value is `method.request.header.Auth`,
    # `method.request.querystring.Name`. These parameters will be used to
    # derive the authorization caching key and to perform runtime validation
    # of the `REQUEST` authorizer by verifying all of the identity-related
    # request parameters are present, not null and non-empty. Only when this
    # is true does the authorizer invoke the authorizer Lambda function,
    # otherwise, it returns a 401 Unauthorized response without calling the
    # Lambda function. The valid value is a string of comma-separated
    # mapping expressions of the specified request parameters. When the
    # authorization caching is not enabled, this property is optional. For a
    # `JWT` authorizer, this is required and must be a single request-header
    # mapping expression, `method.request.header.`, for example,
    # `method.request.header.Authorization`. Query string parameters are not
    # supported, and there is no default.
    member identity_source : ::String, "identitySource"

    # A validation expression for the incoming identity token. For `TOKEN`
    # authorizers, this value is a regular expression. For
    # `COGNITO_USER_POOLS` authorizers, API Gateway will match the `aud`
    # field of the incoming token from the client against the specified
    # regular expression. It will invoke the authorizer's Lambda function
    # when there is a match. Otherwise, it will return a 401 Unauthorized
    # response without calling the Lambda function. The validation
    # expression does not apply to the `REQUEST` or `JWT` authorizer.
    member identity_validation_expression : ::String, "identityValidationExpression"

    # The TTL in seconds of cached authorizer results. If it equals 0,
    # authorization caching is disabled. If it is greater than 0, API
    # Gateway will cache authorizer responses. If this field is not set, the
    # default value is 300. The maximum value is 3600, or 1 hour. This
    # property is not supported for `JWT` authorizers.
    member authorizer_result_ttl_in_seconds : ::Int32, "authorizerResultTtlInSeconds"

    # The configuration returned for a JWT authorizer. This field is present
    # only when `type` is `JWT`.
    member jwt_configuration : AWS::APIGateway::JwtConfiguration, "jwtConfiguration"

    define_shape_methods
  end

  # The authorizer type. Valid values are `TOKEN` for a Lambda function
  # using a single authorization token submitted in a custom header,
  # `REQUEST` for a Lambda function using incoming request parameters,
  # `COGNITO_USER_POOLS` for using an Amazon Cognito user pool, and `JWT`
  # for using a native JWT authorizer with the trusted issuers, audiences,
  # and signing algorithms that you declare.
  ::AWS::Core.define_aws_enum(::AWS::APIGateway::AuthorizerType, AuthorizerType,
    {Token, "TOKEN", ""},
    {Request, "REQUEST", ""},
    {CognitoUserPools, "COGNITO_USER_POOLS", ""},
    {Jwt, "JWT", ""},
  )

  # Represents a collection of Authorizer resources.
  class Authorizers
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current page of elements from this collection.
    member items : ::Array(AWS::APIGateway::Authorizer), "item"

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The submitted request is not valid, for example, the input is incomplete
  # or incorrect. See the accompanying error message for details.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  # Represents the base path that callers of the API must provide as part of
  # the URL after the domain name.
  class BasePathMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The base path name that callers of the API must provide as part of the
    # URL after the domain name.
    member base_path : ::String, "basePath"

    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId"

    # The name of the associated stage.
    member stage : ::String, "stage"

    define_shape_methods
  end

  # Represents a collection of BasePathMapping resources.
  class BasePathMappings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current page of elements from this collection.
    member items : ::Array(AWS::APIGateway::BasePathMapping), "item"

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    define_shape_methods
  end

  # Returns the size of the CacheCluster.
  ::AWS::Core.define_aws_enum(::AWS::APIGateway::CacheClusterSize, CacheClusterSize,
    {Size0Point5Gb, "0.5", ""},
    {Size1Point6Gb, "1.6", ""},
    {Size6Point1Gb, "6.1", ""},
    {Size13Point5Gb, "13.5", ""},
    {Size28Point4Gb, "28.4", ""},
    {Size58Point2Gb, "58.2", ""},
    {Size118Gb, "118", ""},
    {Size237Gb, "237", ""},
  )

  # Returns the status of the CacheCluster.
  ::AWS::Core.define_aws_enum(::AWS::APIGateway::CacheClusterStatus, CacheClusterStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {Available, "AVAILABLE", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {NotAvailable, "NOT_AVAILABLE", ""},
    {FlushInProgress, "FLUSH_IN_PROGRESS", ""},
  )

  # Configuration settings of a canary deployment.
  class CanarySettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The percent (0-100) of traffic diverted to a canary deployment.
    member percent_traffic : ::Float64, "percentTraffic", default: 0.0, converter: AWS::JSON::Float64Converter

    # The ID of the canary deployment.
    member deployment_id : ::String, "deploymentId"

    # Stage variables overridden for a canary release deployment, including
    # new stage variables introduced in the canary. These stage variables
    # are represented as a string-to-string map between stage variable names
    # and their values.
    member stage_variable_overrides : ::Hash(::String, ::String), "stageVariableOverrides"

    # A Boolean flag to indicate whether the canary deployment uses the
    # stage cache or not.
    member use_stage_cache : ::Bool, "useStageCache", default: false

    define_shape_methods
  end

  # Represents a client certificate used to configure client-side SSL
  # authentication while sending requests to the integration endpoint.
  class ClientCertificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the client certificate.
    member client_certificate_id : ::String, "clientCertificateId"

    # The description of the client certificate.
    member description : ::String, "description"

    # The PEM-encoded public key of the client certificate, which can be
    # used to configure certificate authentication in the integration
    # endpoint .
    member pem_encoded_certificate : ::String, "pemEncodedCertificate"

    # The timestamp when the client certificate was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the client certificate will expire.
    member expiration_date : ::Time, "expirationDate", converter: AWS::JSON::EpochSecondsConverter

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Represents a collection of ClientCertificate resources.
  class ClientCertificates
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current page of elements from this collection.
    member items : ::Array(AWS::APIGateway::ClientCertificate), "item"

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request configuration has conflicts. For details, see the
  # accompanying error message.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::APIGateway::ConnectionType, ConnectionType,
    {Internet, "INTERNET", ""},
    {VpcLink, "VPC_LINK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::APIGateway::ContentHandlingStrategy, ContentHandlingStrategy,
    {ConvertToBinary, "CONVERT_TO_BINARY", ""},
    {ConvertToText, "CONVERT_TO_TEXT", ""},
  )

  # Request to create an ApiKey resource.
  class CreateApiKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the ApiKey.
    member name : ::String, "name"

    # The description of the ApiKey.
    member description : ::String, "description"

    # Specifies whether the ApiKey can be used by callers.
    member enabled : ::Bool, "enabled"

    # Specifies whether (`true`) or not (`false`) the key identifier is
    # distinct from the created API key value. This parameter is deprecated
    # and should not be used.
    member generate_distinct_id : ::Bool, "generateDistinctId"

    # Specifies a value of the API key.
    member value : ::String, "value"

    # DEPRECATED FOR USAGE PLANS - Specifies stages associated with the API
    # key.
    member stage_keys : ::Array(AWS::APIGateway::StageKey), "stageKeys"

    # An Amazon Web Services Marketplace customer identifier, when
    # integrating with the Amazon Web Services SaaS Marketplace.
    member customer_id : ::String, "customerId"

    # The key-value map of strings. The valid character set is
    # [a-zA-Z+-=._:/]. The tag key can be up to 128 characters and must not
    # start with `aws:`. The tag value can be up to 256 characters.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Request to add a new Authorizer to an existing RestApi resource.
  class CreateAuthorizerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The name of the authorizer.
    member name : ::String, "name", required: true

    # **Required.**
    # The authorizer type. Valid values are `TOKEN` for a Lambda function
    # using a single authorization token submitted in a custom header,
    # `REQUEST` for a Lambda function using incoming request parameters,
    # `COGNITO_USER_POOLS` for using an Amazon Cognito user pool, and `JWT`
    # for using a native JWT authorizer with the trusted issuers, audiences,
    # and signing algorithms that you declare.
    member type_ : (AWS::APIGateway::AuthorizerType | ::String), "type", converter: AWS::APIGateway::Converters::AuthorizerType, required: true

    # A list of the Amazon Cognito user pool ARNs for the
    # `COGNITO_USER_POOLS` authorizer. Each element is of this format:
    # `arn:aws:cognito-idp:{region}:{account_id}:userpool/{user_pool_id}`.
    # For a `TOKEN` or `REQUEST` authorizer, this is not defined. This
    # property is not supported for `JWT` authorizers.
    member provider_ar_ns : ::Array(::String), "providerARNs"

    # Optional customer-defined field, used in OpenAPI imports and exports
    # without functional impact.
    member auth_type : ::String, "authType"

    # Specifies the authorizer's Uniform Resource Identifier (URI). For
    # `TOKEN` or `REQUEST` authorizers, this must be a well-formed Lambda
    # function URI, for example,
    # `arn:aws:apigateway:us-west-2:lambda:path/2015-03-31/functions/arn:aws:lambda:us-west-2:{account_id}:function:{lambda_function_name}/invocations`.
    # In general, the URI has this form
    # `arn:aws:apigateway:{region}:lambda:path/{service_api}`, where
    # `{region}` is the same as the region hosting the Lambda function,
    # `path` indicates that the remaining substring in the URI should be
    # treated as the path to the resource, including the initial `/`. For
    # Lambda functions, this is usually of the form
    # `/2015-03-31/functions/[FunctionARN]/invocations`. This property is
    # not supported for `JWT` authorizers.
    member authorizer_uri : ::String, "authorizerUri"

    # Specifies the required credentials as an IAM role for API Gateway to
    # invoke the authorizer. To specify an IAM role for API Gateway to
    # assume, use the role's Amazon Resource Name (ARN). To use
    # resource-based permissions on the Lambda function, specify null. This
    # property is not supported for `JWT` authorizers.
    member authorizer_credentials : ::String, "authorizerCredentials"

    # The identity source for which authorization is requested. For a
    # `TOKEN` or `COGNITO_USER_POOLS` authorizer, this is required and
    # specifies the request header mapping expression for the custom header
    # holding the authorization token submitted by the client. For example,
    # if the token header name is `Auth`, the header mapping expression is
    # `method.request.header.Auth`. For the `REQUEST` authorizer, this is
    # required when authorization caching is enabled. The value is a
    # comma-separated string of one or more mapping expressions of the
    # specified request parameters. For example, if an `Auth` header, a
    # `Name` query string parameter are defined as identity sources, this
    # value is `method.request.header.Auth,
    # method.request.querystring.Name`. These parameters will be used to
    # derive the authorization caching key and to perform runtime validation
    # of the `REQUEST` authorizer by verifying all of the identity-related
    # request parameters are present, not null and non-empty. Only when this
    # is true does the authorizer invoke the authorizer Lambda function,
    # otherwise, it returns a 401 Unauthorized response without calling the
    # Lambda function. The valid value is a string of comma-separated
    # mapping expressions of the specified request parameters. When the
    # authorization caching is not enabled, this property is optional. For a
    # `JWT` authorizer, this is required and must be a single request-header
    # mapping expression, `method.request.header.`, for example,
    # `method.request.header.Authorization`. Query string parameters are not
    # supported, and there is no default.
    member identity_source : ::String, "identitySource"

    # A validation expression for the incoming identity token. For `TOKEN`
    # authorizers, this value is a regular expression. For
    # `COGNITO_USER_POOLS` authorizers, API Gateway will match the `aud`
    # field of the incoming token from the client against the specified
    # regular expression. It will invoke the authorizer's Lambda function
    # when there is a match. Otherwise, it will return a 401 Unauthorized
    # response without calling the Lambda function. The validation
    # expression does not apply to the `REQUEST` or `JWT` authorizer.
    member identity_validation_expression : ::String, "identityValidationExpression"

    # The TTL in seconds of cached authorizer results. If it equals 0,
    # authorization caching is disabled. If it is greater than 0, API
    # Gateway will cache authorizer responses. If this field is not set, the
    # default value is 300. The maximum value is 3600, or 1 hour. This
    # property is not supported for `JWT` authorizers.
    member authorizer_result_ttl_in_seconds : ::Int32, "authorizerResultTtlInSeconds"

    # The configuration for a JWT authorizer. Required for JWT authorizers.
    member jwt_configuration : AWS::APIGateway::JwtConfigurationInput, "jwtConfiguration"

    define_shape_methods
  end

  # Requests API Gateway to create a new BasePathMapping resource.
  class CreateBasePathMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain name of the BasePathMapping resource to create.
    member domain_name : ::String, "domainName", ignore_serialize: true, required: true, http: {location: :label, wire: "domainName"}

    # The identifier for the domain name resource. Required for private
    # custom domain names.
    member domain_name_id : ::String, "domainNameId", ignore_serialize: true, http: {location: :query, wire: "domainNameId"}

    # The base path name that callers of the API must provide as part of the
    # URL after the domain name. This value must be unique for all of the
    # mappings across a single API. Specify '(none)' if you do not want
    # callers to specify a base path name after the domain name.
    member base_path : ::String, "basePath"

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", required: true

    # The name of the API's stage that you want to use for this mapping.
    # Specify '(none)' if you want callers to explicitly specify the stage
    # name after any base path name.
    member stage : ::String, "stage"

    define_shape_methods
  end

  # Requests API Gateway to create a Deployment resource.
  class CreateDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # The name of the Stage resource for the Deployment resource to create.
    member stage_name : ::String, "stageName"

    # The description of the Stage resource for the Deployment resource to
    # create.
    member stage_description : ::String, "stageDescription"

    # The description for the Deployment resource to create.
    member description : ::String, "description"

    # Enables a cache cluster for the Stage resource specified in the input.
    member cache_cluster_enabled : ::Bool, "cacheClusterEnabled"

    # The stage's cache capacity in GB. For more information about choosing
    # a cache size, see [Enabling API caching to enhance
    # responsiveness](https://docs.aws.amazon.com/apigateway/latest/developerguide/api-gateway-caching.html).
    member cache_cluster_size : (AWS::APIGateway::CacheClusterSize | ::String), "cacheClusterSize", converter: AWS::APIGateway::Converters::CacheClusterSize

    # A map that defines the stage variables for the Stage resource that is
    # associated with the new deployment. Variable names can have
    # alphanumeric and underscore characters, and the values must match
    # `[A-Za-z0-9-._~:/?#&=,]+`.
    member variables : ::Hash(::String, ::String), "variables"

    # The input configuration for the canary deployment when the deployment
    # is a canary release deployment.
    member canary_settings : AWS::APIGateway::DeploymentCanarySettings, "canarySettings"

    # Specifies whether active tracing with X-ray is enabled for the Stage.
    member tracing_enabled : ::Bool, "tracingEnabled"

    define_shape_methods
  end

  # Creates a new documentation part of a given API.
  class CreateDocumentationPartRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The location of the targeted API entity of the to-be-created
    # documentation part.
    member location : AWS::APIGateway::DocumentationPartLocation, "location", required: true

    # **Required.**
    # The new documentation content map of the targeted API entity. Enclosed
    # key-value pairs are API-specific, but only OpenAPI-compliant key-value
    # pairs can be exported and, hence, published.
    member properties : ::String, "properties", required: true

    define_shape_methods
  end

  # Creates a new documentation version of a given API.
  class CreateDocumentationVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The version identifier of the new snapshot.
    member documentation_version : ::String, "documentationVersion", required: true

    # The stage name to be associated with the new documentation snapshot.
    member stage_name : ::String, "stageName"

    # A description about the new documentation snapshot.
    member description : ::String, "description"

    define_shape_methods
  end

  class CreateDomainNameAccessAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the domain name.
    member domain_name_arn : ::String, "domainNameArn", required: true

    # **Required.**
    # The type of the domain name access association source.
    member access_association_source_type : (AWS::APIGateway::AccessAssociationSourceType | ::String), "accessAssociationSourceType", converter: AWS::APIGateway::Converters::AccessAssociationSourceType, required: true

    # **Required.**
    # The identifier of the domain name access association source. For a
    # VPCE, the value is the VPC endpoint ID.
    member access_association_source : ::String, "accessAssociationSource", required: true

    # The key-value map of strings. The valid character set is
    # [a-zA-Z+-=._:/]. The tag key can be up to 128 characters and must not
    # start with `aws:`. The tag value can be up to 256 characters.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # A request to create a new domain name.
  class CreateDomainNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the DomainName resource.
    member domain_name : ::String, "domainName", required: true

    # The user-friendly name of the certificate that will be used by
    # edge-optimized endpoint or private endpoint for this domain name.
    member certificate_name : ::String, "certificateName"

    # [Deprecated] The body of the server certificate that will be used by
    # edge-optimized endpoint or private endpoint for this domain name
    # provided by your certificate authority.
    member certificate_body : ::String, "certificateBody"

    # [Deprecated] Your edge-optimized endpoint's domain name certificate's
    # private key.
    member certificate_private_key : ::String, "certificatePrivateKey"

    # [Deprecated] The intermediate certificates and optionally the root
    # certificate, one after the other without any blank lines, used by an
    # edge-optimized endpoint for this domain name. If you include the root
    # certificate, your certificate chain must start with intermediate
    # certificates and end with the root certificate. Use the intermediate
    # certificates that were provided by your certificate authority. Do not
    # include any intermediaries that are not in the chain of trust path.
    member certificate_chain : ::String, "certificateChain"

    # The reference to an Amazon Web Services-managed certificate that will
    # be used by edge-optimized endpoint or private endpoint for this domain
    # name. Certificate Manager is the only supported source.
    member certificate_arn : ::String, "certificateArn"

    # The user-friendly name of the certificate that will be used by
    # regional endpoint for this domain name.
    member regional_certificate_name : ::String, "regionalCertificateName"

    # The reference to an Amazon Web Services-managed certificate that will
    # be used by regional endpoint for this domain name. Certificate Manager
    # is the only supported source.
    member regional_certificate_arn : ::String, "regionalCertificateArn"

    # The endpoint configuration of this DomainName showing the endpoint
    # types and IP address types of the domain name.
    member endpoint_configuration : AWS::APIGateway::EndpointConfiguration, "endpointConfiguration"

    # The key-value map of strings. The valid character set is
    # [a-zA-Z+-=._:/]. The tag key can be up to 128 characters and must not
    # start with `aws:`. The tag value can be up to 256 characters.
    member tags : ::Hash(::String, ::String), "tags"

    # The Transport Layer Security (TLS) version + cipher suite for this
    # DomainName.
    member security_policy : (AWS::APIGateway::SecurityPolicy | ::String), "securityPolicy", converter: AWS::APIGateway::Converters::SecurityPolicy

    # The endpoint access mode of the DomainName. Only available for
    # DomainNames that use security policies that start with
    # `SecurityPolicy_`.
    member endpoint_access_mode : (AWS::APIGateway::EndpointAccessMode | ::String), "endpointAccessMode", converter: AWS::APIGateway::Converters::EndpointAccessMode

    member mutual_tls_authentication : AWS::APIGateway::MutualTlsAuthenticationInput, "mutualTlsAuthentication"

    # The ARN of the public certificate issued by ACM to validate ownership
    # of your custom domain. Only required when configuring mutual TLS and
    # using an ACM imported or private CA certificate ARN as the
    # regionalCertificateArn.
    member ownership_verification_certificate_arn : ::String, "ownershipVerificationCertificateArn"

    # A stringified JSON policy document that applies to the `execute-api`
    # service for this DomainName regardless of the caller and Method
    # configuration. Supported only for private custom domain names.
    member policy : ::String, "policy"

    # The routing mode for this domain name. The routing mode determines how
    # API Gateway sends traffic from your custom domain name to your private
    # APIs.
    member routing_mode : (AWS::APIGateway::RoutingMode | ::String), "routingMode", converter: AWS::APIGateway::Converters::RoutingMode

    define_shape_methods
  end

  # Request to add a new Model to an existing RestApi resource.
  class CreateModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The RestApi identifier under which the Model will be created.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The name of the model. Must be alphanumeric.
    member name : ::String, "name", required: true

    # The description of the model.
    member description : ::String, "description"

    # The schema for the model. For `application/json` models, this should
    # be JSON schema draft 4 model. The maximum size of the model is 400 KB.
    member schema : ::String, "schema"

    # **Required.**
    # The content-type for the model.
    member content_type : ::String, "contentType", required: true

    define_shape_methods
  end

  # Creates a RequestValidator of a given RestApi.
  class CreateRequestValidatorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # The name of the to-be-created RequestValidator.
    member name : ::String, "name"

    # A Boolean flag to indicate whether to validate request body according
    # to the configured model schema for the method (`true`) or not
    # (`false`).
    member validate_request_body : ::Bool, "validateRequestBody"

    # A Boolean flag to indicate whether to validate request parameters,
    # `true`, or not `false`.
    member validate_request_parameters : ::Bool, "validateRequestParameters"

    define_shape_methods
  end

  # Requests API Gateway to create a Resource resource.
  class CreateResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The parent resource's identifier.
    member parent_id : ::String, "parentId", ignore_serialize: true, required: true, http: {location: :label, wire: "parentId"}

    # **Required.**
    # The last path segment for this resource.
    member path_part : ::String, "pathPart", required: true

    define_shape_methods
  end

  # The POST Request to add a new RestApi resource to your collection.
  class CreateRestApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the RestApi.
    member name : ::String, "name", required: true

    # The description of the RestApi.
    member description : ::String, "description"

    # A version identifier for the API.
    member version : ::String, "version"

    # The ID of the RestApi that you want to clone from.
    member clone_from : ::String, "cloneFrom"

    # The list of binary media types supported by the RestApi. By default,
    # the RestApi supports only UTF-8-encoded text payloads.
    member binary_media_types : ::Array(::String), "binaryMediaTypes"

    # A nullable integer that is used to enable compression (with
    # non-negative between 0 and 10485760 (10M) bytes, inclusive) or disable
    # compression (with a null value) on an API. When compression is
    # enabled, compression or decompression is not applied on the payload if
    # the payload size is smaller than this value. Setting it to zero allows
    # compression for any payload size.
    member minimum_compression_size : ::Int32, "minimumCompressionSize"

    # The source of the API key for metering requests according to a usage
    # plan. Valid values are: `HEADER` to read the API key from the
    # `X-API-Key` header of a request. `AUTHORIZER` to read the API key from
    # the `UsageIdentifierKey` from a custom authorizer.
    member api_key_source : (AWS::APIGateway::ApiKeySourceType | ::String), "apiKeySource", converter: AWS::APIGateway::Converters::ApiKeySourceType

    # The endpoint configuration of this RestApi showing the endpoint types
    # and IP address types of the API.
    member endpoint_configuration : AWS::APIGateway::EndpointConfiguration, "endpointConfiguration"

    # A stringified JSON policy document that applies to this RestApi
    # regardless of the caller and Method configuration.
    member policy : ::String, "policy"

    # The key-value map of strings. The valid character set is
    # [a-zA-Z+-=._:/]. The tag key can be up to 128 characters and must not
    # start with `aws:`. The tag value can be up to 256 characters.
    member tags : ::Hash(::String, ::String), "tags"

    # Specifies whether clients can invoke your API by using the default
    # `execute-api` endpoint. By default, clients can invoke your API with
    # the default `https://{api_id}.execute-api.{region}.amazonaws.com`
    # endpoint. To require that clients use a custom domain name to invoke
    # your API, disable the default endpoint
    member disable_execute_api_endpoint : ::Bool, "disableExecuteApiEndpoint"

    # The Transport Layer Security (TLS) version + cipher suite for this
    # RestApi.
    member security_policy : (AWS::APIGateway::SecurityPolicy | ::String), "securityPolicy", converter: AWS::APIGateway::Converters::SecurityPolicy

    # The endpoint access mode of the RestApi. Only available for RestApis
    # that use security policies that start with `SecurityPolicy_`.
    member endpoint_access_mode : (AWS::APIGateway::EndpointAccessMode | ::String), "endpointAccessMode", converter: AWS::APIGateway::Converters::EndpointAccessMode

    define_shape_methods
  end

  # Requests API Gateway to create a Stage resource.
  class CreateStageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The name for the Stage resource. Stage names can only contain
    # alphanumeric characters, hyphens, and underscores. Maximum length is
    # 128 characters.
    member stage_name : ::String, "stageName", required: true

    # **Required.**
    # The identifier of the Deployment resource for the Stage resource.
    member deployment_id : ::String, "deploymentId", required: true

    # The description of the Stage resource.
    member description : ::String, "description"

    # Whether cache clustering is enabled for the stage.
    member cache_cluster_enabled : ::Bool, "cacheClusterEnabled"

    # The stage's cache capacity in GB. For more information about choosing
    # a cache size, see [Enabling API caching to enhance
    # responsiveness](https://docs.aws.amazon.com/apigateway/latest/developerguide/api-gateway-caching.html).
    member cache_cluster_size : (AWS::APIGateway::CacheClusterSize | ::String), "cacheClusterSize", converter: AWS::APIGateway::Converters::CacheClusterSize

    # A map that defines the stage variables for the new Stage resource.
    # Variable names can have alphanumeric and underscore characters, and
    # the values must match `[A-Za-z0-9-._~:/?#&=,]+`.
    member variables : ::Hash(::String, ::String), "variables"

    # The version of the associated API documentation.
    member documentation_version : ::String, "documentationVersion"

    # The canary deployment settings of this stage.
    member canary_settings : AWS::APIGateway::CanarySettings, "canarySettings"

    # Specifies whether active tracing with X-ray is enabled for the Stage.
    member tracing_enabled : ::Bool, "tracingEnabled"

    # The key-value map of strings. The valid character set is
    # [a-zA-Z+-=._:/]. The tag key can be up to 128 characters and must not
    # start with `aws:`. The tag value can be up to 256 characters.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The POST request to create a usage plan key for adding an existing API
  # key to a usage plan.
  class CreateUsagePlanKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Id of the UsagePlan resource representing the usage plan
    # containing the to-be-created UsagePlanKey resource representing a plan
    # customer.
    member usage_plan_id : ::String, "usagePlanId", ignore_serialize: true, required: true, http: {location: :label, wire: "usagePlanId"}

    # **Required.**
    # The identifier of a UsagePlanKey resource for a plan customer.
    member key_id : ::String, "keyId", required: true

    # **Required.**
    # The type of a UsagePlanKey resource for a plan customer.
    member key_type : ::String, "keyType", required: true

    define_shape_methods
  end

  # The POST request to create a usage plan with the name, description,
  # throttle limits and quota limits, as well as the associated API stages,
  # specified in the payload.
  class CreateUsagePlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the usage plan.
    member name : ::String, "name", required: true

    # The description of the usage plan.
    member description : ::String, "description"

    # The associated API stages of the usage plan.
    member api_stages : ::Array(AWS::APIGateway::ApiStage), "apiStages"

    # The throttling limits of the usage plan.
    member throttle : AWS::APIGateway::ThrottleSettings, "throttle"

    # The quota of the usage plan.
    member quota : AWS::APIGateway::QuotaSettings, "quota"

    # The key-value map of strings. The valid character set is
    # [a-zA-Z+-=._:/]. The tag key can be up to 128 characters and must not
    # start with `aws:`. The tag value can be up to 256 characters.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Creates a VPC link, under the caller's account in a selected region, in
  # an asynchronous operation that typically takes 2-4 minutes to complete
  # and become operational. The caller must have permissions to create and
  # update VPC Endpoint services.
  class CreateVpcLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name used to label and identify the VPC link.
    member name : ::String, "name", required: true

    # The description of the VPC link.
    member description : ::String, "description"

    # **Required.**
    # The ARN of the network load balancer of the VPC targeted by the VPC
    # link. The network load balancer must be owned by the same Amazon Web
    # Services account of the API owner.
    member target_arns : ::Array(::String), "targetArns", required: true

    # The key-value map of strings. The valid character set is
    # [a-zA-Z+-=._:/]. The tag key can be up to 128 characters and must not
    # start with `aws:`. The tag value can be up to 256 characters.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # A request to delete the ApiKey resource.
  class DeleteApiKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the ApiKey resource to be deleted.
    member api_key : ::String, "apiKey", ignore_serialize: true, required: true, http: {location: :label, wire: "apiKey"}

    define_shape_methods
  end

  # Request to delete an existing Authorizer resource.
  class DeleteAuthorizerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The identifier of the Authorizer resource.
    member authorizer_id : ::String, "authorizerId", ignore_serialize: true, required: true, http: {location: :label, wire: "authorizerId"}

    define_shape_methods
  end

  # A request to delete the BasePathMapping resource.
  class DeleteBasePathMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain name of the BasePathMapping resource to delete.
    member domain_name : ::String, "domainName", ignore_serialize: true, required: true, http: {location: :label, wire: "domainName"}

    # The identifier for the domain name resource. Supported only for
    # private custom domain names.
    member domain_name_id : ::String, "domainNameId", ignore_serialize: true, http: {location: :query, wire: "domainNameId"}

    # **Required.**
    # The base path name of the BasePathMapping resource to delete.
    #
    # To specify an empty base path, set this parameter to `'(none)'`.
    member base_path : ::String, "basePath", ignore_serialize: true, required: true, http: {location: :label, wire: "basePath"}

    define_shape_methods
  end

  # A request to delete the ClientCertificate resource.
  class DeleteClientCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the ClientCertificate resource to be deleted.
    member client_certificate_id : ::String, "clientCertificateId", ignore_serialize: true, required: true, http: {location: :label, wire: "clientCertificateId"}

    define_shape_methods
  end

  # Requests API Gateway to delete a Deployment resource.
  class DeleteDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The identifier of the Deployment resource to delete.
    member deployment_id : ::String, "deploymentId", ignore_serialize: true, required: true, http: {location: :label, wire: "deploymentId"}

    define_shape_methods
  end

  # Deletes an existing documentation part of an API.
  class DeleteDocumentationPartRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The identifier of the to-be-deleted documentation part.
    member documentation_part_id : ::String, "documentationPartId", ignore_serialize: true, required: true, http: {location: :label, wire: "documentationPartId"}

    define_shape_methods
  end

  # Deletes an existing documentation version of an API.
  class DeleteDocumentationVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The version identifier of a to-be-deleted documentation snapshot.
    member documentation_version : ::String, "documentationVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "documentationVersion"}

    define_shape_methods
  end

  class DeleteDomainNameAccessAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the domain name access association resource.
    member domain_name_access_association_arn : ::String, "domainNameAccessAssociationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "domainNameAccessAssociationArn"}

    define_shape_methods
  end

  # A request to delete the DomainName resource.
  class DeleteDomainNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the DomainName resource to be deleted.
    member domain_name : ::String, "domainName", ignore_serialize: true, required: true, http: {location: :label, wire: "domainName"}

    # The identifier for the domain name resource. Supported only for
    # private custom domain names.
    member domain_name_id : ::String, "domainNameId", ignore_serialize: true, http: {location: :query, wire: "domainNameId"}

    define_shape_methods
  end

  # Clears any customization of a GatewayResponse of a specified response
  # type on the given RestApi and resets it with the default settings.
  class DeleteGatewayResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The response type of the associated GatewayResponse.
    member response_type : (AWS::APIGateway::GatewayResponseType | ::String), "responseType", converter: AWS::APIGateway::Converters::GatewayResponseType, ignore_serialize: true, required: true, http: {location: :label, wire: "responseType"}

    define_shape_methods
  end

  # Represents a delete integration request.
  class DeleteIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # Specifies a delete integration request's resource identifier.
    member resource_id : ::String, "resourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceId"}

    # **Required.**
    # Specifies a delete integration request's HTTP method.
    member http_method : ::String, "httpMethod", ignore_serialize: true, required: true, http: {location: :label, wire: "httpMethod"}

    define_shape_methods
  end

  # Represents a delete integration response request.
  class DeleteIntegrationResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # Specifies a delete integration response request's resource identifier.
    member resource_id : ::String, "resourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceId"}

    # **Required.**
    # Specifies a delete integration response request's HTTP method.
    member http_method : ::String, "httpMethod", ignore_serialize: true, required: true, http: {location: :label, wire: "httpMethod"}

    # **Required.**
    # Specifies a delete integration response request's status code.
    member status_code : ::String, "statusCode", ignore_serialize: true, required: true, http: {location: :label, wire: "statusCode"}

    define_shape_methods
  end

  # Request to delete an existing Method resource.
  class DeleteMethodRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The Resource identifier for the Method resource.
    member resource_id : ::String, "resourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceId"}

    # **Required.**
    # The HTTP verb of the Method resource.
    member http_method : ::String, "httpMethod", ignore_serialize: true, required: true, http: {location: :label, wire: "httpMethod"}

    define_shape_methods
  end

  # A request to delete an existing MethodResponse resource.
  class DeleteMethodResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The Resource identifier for the MethodResponse resource.
    member resource_id : ::String, "resourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceId"}

    # **Required.**
    # The HTTP verb of the Method resource.
    member http_method : ::String, "httpMethod", ignore_serialize: true, required: true, http: {location: :label, wire: "httpMethod"}

    # **Required.**
    # The status code identifier for the MethodResponse resource.
    member status_code : ::String, "statusCode", ignore_serialize: true, required: true, http: {location: :label, wire: "statusCode"}

    define_shape_methods
  end

  # Request to delete an existing model in an existing RestApi resource.
  class DeleteModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The name of the model to delete.
    member model_name : ::String, "modelName", ignore_serialize: true, required: true, http: {location: :label, wire: "modelName"}

    define_shape_methods
  end

  # Deletes a specified RequestValidator of a given RestApi.
  class DeleteRequestValidatorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The identifier of the RequestValidator to be deleted.
    member request_validator_id : ::String, "requestValidatorId", ignore_serialize: true, required: true, http: {location: :label, wire: "requestValidatorId"}

    define_shape_methods
  end

  # Request to delete a Resource.
  class DeleteResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The identifier of the Resource resource.
    member resource_id : ::String, "resourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceId"}

    define_shape_methods
  end

  # Request to delete the specified API from your collection.
  class DeleteRestApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    define_shape_methods
  end

  # Requests API Gateway to delete a Stage resource.
  class DeleteStageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The name of the Stage resource to delete.
    member stage_name : ::String, "stageName", ignore_serialize: true, required: true, http: {location: :label, wire: "stageName"}

    define_shape_methods
  end

  # The DELETE request to delete a usage plan key and remove the underlying
  # API key from the associated usage plan.
  class DeleteUsagePlanKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Id of the UsagePlan resource representing the usage plan
    # containing the to-be-deleted UsagePlanKey resource representing a plan
    # customer.
    member usage_plan_id : ::String, "usagePlanId", ignore_serialize: true, required: true, http: {location: :label, wire: "usagePlanId"}

    # **Required.**
    # The Id of the UsagePlanKey resource to be deleted.
    member key_id : ::String, "keyId", ignore_serialize: true, required: true, http: {location: :label, wire: "keyId"}

    define_shape_methods
  end

  # The DELETE request to delete a usage plan of a given plan Id.
  class DeleteUsagePlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Id of the to-be-deleted usage plan.
    member usage_plan_id : ::String, "usagePlanId", ignore_serialize: true, required: true, http: {location: :label, wire: "usagePlanId"}

    define_shape_methods
  end

  # Deletes an existing VpcLink of a specified identifier.
  class DeleteVpcLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the VpcLink. It is used in an Integration to
    # reference this VpcLink.
    member vpc_link_id : ::String, "vpcLinkId", ignore_serialize: true, required: true, http: {location: :label, wire: "vpcLinkId"}

    define_shape_methods
  end

  # An immutable representation of a RestApi resource that can be called by
  # users using Stages. A deployment must be associated with a Stage for it
  # to be callable over the Internet.
  class Deployment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the deployment resource.
    member id : ::String, "id"

    # The description for the deployment resource.
    member description : ::String, "description"

    # The date and time that the deployment resource was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    # A summary of the RestApi at the date and time that the deployment
    # resource was created.
    member api_summary : ::Hash(::String, ::Hash(::String, AWS::APIGateway::MethodSnapshot)), "apiSummary"

    define_shape_methods
  end

  # The input configuration for a canary deployment.
  class DeploymentCanarySettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The percentage (0.0-100.0) of traffic routed to the canary deployment.
    member percent_traffic : ::Float64, "percentTraffic", default: 0.0, converter: AWS::JSON::Float64Converter

    # A stage variable overrides used for the canary release deployment.
    # They can override existing stage variables or add new stage variables
    # for the canary release deployment. These stage variables are
    # represented as a string-to-string map between stage variable names and
    # their values.
    member stage_variable_overrides : ::Hash(::String, ::String), "stageVariableOverrides"

    # A Boolean flag to indicate whether the canary release deployment uses
    # the stage cache or not.
    member use_stage_cache : ::Bool, "useStageCache", default: false

    define_shape_methods
  end

  # Represents a collection resource that contains zero or more references
  # to your existing deployments, and links that guide you on how to
  # interact with your collection. The collection offers a paginated view of
  # the contained deployments.
  class Deployments
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current page of elements from this collection.
    member items : ::Array(AWS::APIGateway::Deployment), "item"

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    define_shape_methods
  end

  # A documentation part for a targeted API entity.
  class DocumentationPart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The DocumentationPart identifier, generated by API Gateway when the
    # `DocumentationPart` is created.
    member id : ::String, "id"

    # The location of the API entity to which the documentation applies.
    # Valid fields depend on the targeted API entity type. All the valid
    # location fields are not required. If not explicitly specified, a valid
    # location field is treated as a wildcard and associated documentation
    # content may be inherited by matching entities, unless overridden.
    member location : AWS::APIGateway::DocumentationPartLocation, "location"

    # A content map of API-specific key-value pairs describing the targeted
    # API entity. The map must be encoded as a JSON string, e.g., `"{
    # \"description\": \"The API does ...\" }"`. Only OpenAPI-compliant
    # documentation-related fields from the properties map are exported and,
    # hence, published as part of the API entity definitions, while the
    # original documentation parts are exported in a OpenAPI extension of
    # `x-amazon-apigateway-documentation`.
    member properties : ::String, "properties"

    define_shape_methods
  end

  # A collection of the imported DocumentationPart identifiers.
  class DocumentationPartIds
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the returned documentation part identifiers.
    member ids : ::Array(::String), "ids"

    # A list of warning messages reported during import of documentation
    # parts.
    member warnings : ::Array(::String), "warnings"

    define_shape_methods
  end

  # Specifies the target API entity to which the documentation applies.
  class DocumentationPartLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of API entity to which the documentation content applies.
    # Valid values are `API`, `AUTHORIZER`, `MODEL`, `RESOURCE`, `METHOD`,
    # `PATH_PARAMETER`, `QUERY_PARAMETER`, `REQUEST_HEADER`, `REQUEST_BODY`,
    # `RESPONSE`, `RESPONSE_HEADER`, and `RESPONSE_BODY`. Content
    # inheritance does not apply to any entity of the `API`, `AUTHORIZER`,
    # `METHOD`, `MODEL`, `REQUEST_BODY`, or `RESOURCE` type.
    member type_ : (AWS::APIGateway::DocumentationPartType | ::String), "type", converter: AWS::APIGateway::Converters::DocumentationPartType, required: true

    # The URL path of the target. It is a valid field for the API entity
    # types of `RESOURCE`, `METHOD`, `PATH_PARAMETER`, `QUERY_PARAMETER`,
    # `REQUEST_HEADER`, `REQUEST_BODY`, `RESPONSE`, `RESPONSE_HEADER`, and
    # `RESPONSE_BODY`. The default value is `/` for the root resource. When
    # an applicable child entity inherits the content of another entity of
    # the same type with more general specifications of the other `location`
    # attributes, the child entity's `path` attribute must match that of the
    # parent entity as a prefix.
    member path : ::String, "path"

    # The HTTP verb of a method. It is a valid field for the API entity
    # types of `METHOD`, `PATH_PARAMETER`, `QUERY_PARAMETER`,
    # `REQUEST_HEADER`, `REQUEST_BODY`, `RESPONSE`, `RESPONSE_HEADER`, and
    # `RESPONSE_BODY`. The default value is `*` for any method. When an
    # applicable child entity inherits the content of an entity of the same
    # type with more general specifications of the other `location`
    # attributes, the child entity's `method` attribute must match that of
    # the parent entity exactly.
    member method : ::String, "method"

    # The HTTP status code of a response. It is a valid field for the API
    # entity types of `RESPONSE`, `RESPONSE_HEADER`, and `RESPONSE_BODY`.
    # The default value is `*` for any status code. When an applicable child
    # entity inherits the content of an entity of the same type with more
    # general specifications of the other `location` attributes, the child
    # entity's `statusCode` attribute must match that of the parent entity
    # exactly.
    member status_code : ::String, "statusCode"

    # The name of the targeted API entity. It is a valid and required field
    # for the API entity types of `AUTHORIZER`, `MODEL`, `PATH_PARAMETER`,
    # `QUERY_PARAMETER`, `REQUEST_HEADER`, `REQUEST_BODY` and
    # `RESPONSE_HEADER`. It is an invalid field for any other entity type.
    member name : ::String, "name"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::APIGateway::DocumentationPartType, DocumentationPartType,
    {Api, "API", ""},
    {Authorizer, "AUTHORIZER", ""},
    {Model, "MODEL", ""},
    {Resource, "RESOURCE", ""},
    {Method, "METHOD", ""},
    {PathParameter, "PATH_PARAMETER", ""},
    {QueryParameter, "QUERY_PARAMETER", ""},
    {RequestHeader, "REQUEST_HEADER", ""},
    {RequestBody, "REQUEST_BODY", ""},
    {Response, "RESPONSE", ""},
    {ResponseHeader, "RESPONSE_HEADER", ""},
    {ResponseBody, "RESPONSE_BODY", ""},
  )

  # The collection of documentation parts of an API.
  class DocumentationParts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current page of elements from this collection.
    member items : ::Array(AWS::APIGateway::DocumentationPart), "item"

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    define_shape_methods
  end

  # A snapshot of the documentation of an API.
  class DocumentationVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version identifier of the API documentation snapshot.
    member version : ::String, "version"

    # The date when the API documentation snapshot is created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    # The description of the API documentation snapshot.
    member description : ::String, "description"

    define_shape_methods
  end

  # The collection of documentation snapshots of an API.
  class DocumentationVersions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current page of elements from this collection.
    member items : ::Array(AWS::APIGateway::DocumentationVersion), "item"

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    define_shape_methods
  end

  # Represents a custom domain name as a user-friendly host name of an API
  # (RestApi).
  class DomainName
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The custom domain name as an API host name, for example,
    # `my-api.example.com`.
    member domain_name : ::String, "domainName"

    # The identifier for the domain name resource. Supported only for
    # private custom domain names.
    member domain_name_id : ::String, "domainNameId"

    # The ARN of the domain name.
    member domain_name_arn : ::String, "domainNameArn"

    # The name of the certificate that will be used by edge-optimized
    # endpoint or private endpoint for this domain name.
    member certificate_name : ::String, "certificateName"

    # The reference to an Amazon Web Services-managed certificate that will
    # be used by edge-optimized endpoint or private endpoint for this domain
    # name. Certificate Manager is the only supported source.
    member certificate_arn : ::String, "certificateArn"

    # The timestamp when the certificate that was used by edge-optimized
    # endpoint or private endpoint for this domain name was uploaded.
    member certificate_upload_date : ::Time, "certificateUploadDate", converter: AWS::JSON::EpochSecondsConverter

    # The domain name associated with the regional endpoint for this custom
    # domain name. You set up this association by adding a DNS record that
    # points the custom domain name to this regional domain name. The
    # regional domain name is returned by API Gateway when you create a
    # regional endpoint.
    member regional_domain_name : ::String, "regionalDomainName"

    # The region-specific Amazon Route 53 Hosted Zone ID of the regional
    # endpoint. For more information, see Set up a Regional Custom Domain
    # Name and Amazon Web Services Regions and Endpoints for API Gateway.
    member regional_hosted_zone_id : ::String, "regionalHostedZoneId"

    # The name of the certificate that will be used for validating the
    # regional domain name.
    member regional_certificate_name : ::String, "regionalCertificateName"

    # The reference to an Amazon Web Services-managed certificate that will
    # be used for validating the regional domain name. Certificate Manager
    # is the only supported source.
    member regional_certificate_arn : ::String, "regionalCertificateArn"

    # The domain name of the Amazon CloudFront distribution associated with
    # this custom domain name for an edge-optimized endpoint. You set up
    # this association when adding a DNS record pointing the custom domain
    # name to this distribution name. For more information about CloudFront
    # distributions, see the Amazon CloudFront documentation.
    member distribution_domain_name : ::String, "distributionDomainName"

    # The region-agnostic Amazon Route 53 Hosted Zone ID of the
    # edge-optimized endpoint. The valid value is `Z2FDTNDATAQYW2` for all
    # the regions. For more information, see Set up a Regional Custom Domain
    # Name and Amazon Web Services Regions and Endpoints for API Gateway.
    member distribution_hosted_zone_id : ::String, "distributionHostedZoneId"

    # The endpoint configuration of this DomainName showing the endpoint
    # types and IP address types of the domain name.
    member endpoint_configuration : AWS::APIGateway::EndpointConfiguration, "endpointConfiguration"

    # The status of the DomainName migration. The valid values are
    # `AVAILABLE` and `UPDATING`. If the status is `UPDATING`, the domain
    # cannot be modified further until the existing operation is complete.
    # If it is `AVAILABLE`, the domain can be updated.
    member domain_name_status : (AWS::APIGateway::DomainNameStatus | ::String), "domainNameStatus", converter: AWS::APIGateway::Converters::DomainNameStatus

    # An optional text message containing detailed information about status
    # of the DomainName migration.
    member domain_name_status_message : ::String, "domainNameStatusMessage"

    # The Transport Layer Security (TLS) version + cipher suite for this
    # DomainName.
    member security_policy : (AWS::APIGateway::SecurityPolicy | ::String), "securityPolicy", converter: AWS::APIGateway::Converters::SecurityPolicy

    # The endpoint access mode of the DomainName.
    member endpoint_access_mode : (AWS::APIGateway::EndpointAccessMode | ::String), "endpointAccessMode", converter: AWS::APIGateway::Converters::EndpointAccessMode

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The mutual TLS authentication configuration for a custom domain name.
    # If specified, API Gateway performs two-way authentication between the
    # client and the server. Clients must present a trusted certificate to
    # access your API.
    member mutual_tls_authentication : AWS::APIGateway::MutualTlsAuthentication, "mutualTlsAuthentication"

    # The ARN of the public certificate issued by ACM to validate ownership
    # of your custom domain. Only required when configuring mutual TLS and
    # using an ACM imported or private CA certificate ARN as the
    # regionalCertificateArn.
    member ownership_verification_certificate_arn : ::String, "ownershipVerificationCertificateArn"

    # A stringified JSON policy document that applies to the API Gateway
    # Management service for this DomainName. This policy document controls
    # access for access association sources to create domain name access
    # associations with this DomainName. Supported only for private custom
    # domain names.
    member management_policy : ::String, "managementPolicy"

    # A stringified JSON policy document that applies to the `execute-api`
    # service for this DomainName regardless of the caller and Method
    # configuration. Supported only for private custom domain names.
    member policy : ::String, "policy"

    # The routing mode for this domain name. The routing mode determines how
    # API Gateway sends traffic from your custom domain name to your private
    # APIs.
    member routing_mode : (AWS::APIGateway::RoutingMode | ::String), "routingMode", converter: AWS::APIGateway::Converters::RoutingMode

    define_shape_methods
  end

  # Represents a domain name access association between an access
  # association source and a private custom domain name. With a domain name
  # access association, an access association source can invoke a private
  # custom domain name while isolated from the public internet.
  class DomainNameAccessAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the domain name access association resource.
    member domain_name_access_association_arn : ::String, "domainNameAccessAssociationArn"

    # The ARN of the domain name.
    member domain_name_arn : ::String, "domainNameArn"

    # The type of the domain name access association source.
    member access_association_source_type : (AWS::APIGateway::AccessAssociationSourceType | ::String), "accessAssociationSourceType", converter: AWS::APIGateway::Converters::AccessAssociationSourceType

    # The ARN of the domain name access association source. For a VPCE, the
    # ARN must be a VPC endpoint.
    member access_association_source : ::String, "accessAssociationSource"

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class DomainNameAccessAssociations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current page of elements from this collection.
    member items : ::Array(AWS::APIGateway::DomainNameAccessAssociation), "item"

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::APIGateway::DomainNameStatus, DomainNameStatus,
    {Available, "AVAILABLE", ""},
    {Updating, "UPDATING", ""},
    {Pending, "PENDING", ""},
    {PendingCertificateReimport, "PENDING_CERTIFICATE_REIMPORT", ""},
    {PendingOwnershipVerification, "PENDING_OWNERSHIP_VERIFICATION", ""},
    {Failed, "FAILED", ""},
  )

  # Represents a collection of DomainName resources.
  class DomainNames
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current page of elements from this collection.
    member items : ::Array(AWS::APIGateway::DomainName), "item"

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::APIGateway::EndpointAccessMode, EndpointAccessMode,
    {Basic, "BASIC", ""},
    {Strict, "STRICT", ""},
  )

  # The endpoint configuration to indicate the types of endpoints an API
  # (RestApi) or its custom domain name (DomainName) has and the IP address
  # types that can invoke it.
  class EndpointConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of endpoint types of an API (RestApi) or its custom domain name
    # (DomainName). For an edge-optimized API and its custom domain name,
    # the endpoint type is `"EDGE"`. For a regional API and its custom
    # domain name, the endpoint type is `REGIONAL`. For a private API, the
    # endpoint type is `PRIVATE`.
    member types : ::Array((AWS::APIGateway::EndpointType | ::String)), "types", converter: ::JSON::ArrayConverter(AWS::APIGateway::Converters::EndpointType)

    # The IP address types that can invoke an API (RestApi) or a DomainName.
    # Use `ipv4` to allow only IPv4 addresses to invoke an API or
    # DomainName, or use `dualstack` to allow both IPv4 and IPv6 addresses
    # to invoke an API or a DomainName. For the `PRIVATE` endpoint type,
    # only `dualstack` is supported.
    member ip_address_type : (AWS::APIGateway::IpAddressType | ::String), "ipAddressType", converter: AWS::APIGateway::Converters::IpAddressType

    # A list of VpcEndpointIds of an API (RestApi) against which to create
    # Route53 ALIASes. It is only supported for `PRIVATE` endpoint type.
    member vpc_endpoint_ids : ::Array(::String), "vpcEndpointIds"

    define_shape_methods
  end

  # The endpoint type. The valid values are `EDGE` for edge-optimized API
  # setup, most suitable for mobile applications; `REGIONAL` for regional
  # API endpoint setup, most suitable for calling from Amazon Web Services
  # Region; and `PRIVATE` for private APIs.
  ::AWS::Core.define_aws_enum(::AWS::APIGateway::EndpointType, EndpointType,
    {Regional, "REGIONAL", ""},
    {Edge, "EDGE", ""},
    {Private, "PRIVATE", ""},
  )

  # The binary blob response to GetExport, which contains the generated SDK.
  class ExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The content-type header value in the HTTP response. This will
    # correspond to a valid 'accept' type in the request.
    member content_type : ::String, "contentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # The content-disposition header value in the HTTP response.
    member content_disposition : ::String, "contentDisposition", ignore_serialize: true, http: {location: :header, wire: "Content-Disposition"}

    # The binary blob response to GetExport, which contains the export.
    member body : ::Bytes, "body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    define_shape_methods
  end

  # Request to flush authorizer cache entries on a specified stage.
  class FlushStageAuthorizersCacheRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The name of the stage to flush.
    member stage_name : ::String, "stageName", ignore_serialize: true, required: true, http: {location: :label, wire: "stageName"}

    define_shape_methods
  end

  # Requests API Gateway to flush a stage's cache.
  class FlushStageCacheRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The name of the stage to flush its cache.
    member stage_name : ::String, "stageName", ignore_serialize: true, required: true, http: {location: :label, wire: "stageName"}

    define_shape_methods
  end

  # A gateway response of a given response type and status code, with
  # optional response parameters and mapping templates.
  class GatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response type of the associated GatewayResponse.
    member response_type : (AWS::APIGateway::GatewayResponseType | ::String), "responseType", converter: AWS::APIGateway::Converters::GatewayResponseType

    # The HTTP status code for this GatewayResponse.
    member status_code : ::String, "statusCode"

    # Response parameters (paths, query strings and headers) of the
    # GatewayResponse as a string-to-string map of key-value pairs.
    member response_parameters : ::Hash(::String, ::String), "responseParameters"

    # Response templates of the GatewayResponse as a string-to-string map of
    # key-value pairs.
    member response_templates : ::Hash(::String, ::String), "responseTemplates"

    # A Boolean flag to indicate whether this GatewayResponse is the default
    # gateway response (`true`) or not (`false`). A default gateway response
    # is one generated by API Gateway without any customization by an API
    # developer.
    member default_response : ::Bool, "defaultResponse", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::APIGateway::GatewayResponseType, GatewayResponseType,
    {Default4Xx, "DEFAULT_4XX", ""},
    {Default5Xx, "DEFAULT_5XX", ""},
    {ResourceNotFound, "RESOURCE_NOT_FOUND", ""},
    {Unauthorized, "UNAUTHORIZED", ""},
    {InvalidApiKey, "INVALID_API_KEY", ""},
    {AccessDenied, "ACCESS_DENIED", ""},
    {AuthorizerFailure, "AUTHORIZER_FAILURE", ""},
    {AuthorizerConfigurationError, "AUTHORIZER_CONFIGURATION_ERROR", ""},
    {InvalidSignature, "INVALID_SIGNATURE", ""},
    {ExpiredToken, "EXPIRED_TOKEN", ""},
    {MissingAuthenticationToken, "MISSING_AUTHENTICATION_TOKEN", ""},
    {IntegrationFailure, "INTEGRATION_FAILURE", ""},
    {IntegrationTimeout, "INTEGRATION_TIMEOUT", ""},
    {ApiConfigurationError, "API_CONFIGURATION_ERROR", ""},
    {UnsupportedMediaType, "UNSUPPORTED_MEDIA_TYPE", ""},
    {BadRequestParameters, "BAD_REQUEST_PARAMETERS", ""},
    {BadRequestBody, "BAD_REQUEST_BODY", ""},
    {RequestTooLarge, "REQUEST_TOO_LARGE", ""},
    {Throttled, "THROTTLED", ""},
    {QuotaExceeded, "QUOTA_EXCEEDED", ""},
    {WafFiltered, "WAF_FILTERED", ""},
  )

  # The collection of the GatewayResponse instances of a RestApi as a
  # `responseType`-to-GatewayResponse object map of key-value pairs. As
  # such, pagination is not supported for querying this collection.
  class GatewayResponses
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the entire collection, because of no pagination support.
    member items : ::Array(AWS::APIGateway::GatewayResponse), "item"

    # The current pagination position in the paged result set. The
    # GatewayResponse collection does not support pagination and the
    # position does not apply here.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    define_shape_methods
  end

  # A request to generate a ClientCertificate resource.
  class GenerateClientCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The description of the ClientCertificate.
    member description : ::String, "description"

    # The key-value map of strings. The valid character set is
    # [a-zA-Z+-=._:/]. The tag key can be up to 128 characters and must not
    # start with `aws:`. The tag value can be up to 256 characters.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Requests API Gateway to get information about the current Account
  # resource.
  class GetAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # A request to get information about the current ApiKey resource.
  class GetApiKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the ApiKey resource.
    member api_key : ::String, "apiKey", ignore_serialize: true, required: true, http: {location: :label, wire: "apiKey"}

    # A boolean flag to specify whether (`true`) or not (`false`) the result
    # contains the key value.
    member include_value : ::Bool, "includeValue", ignore_serialize: true, http: {location: :query, wire: "includeValue"}

    define_shape_methods
  end

  # A request to get information about the current ApiKeys resource.
  class GetApiKeysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    # The maximum number of returned results per page. The default value is
    # 25 and the maximum value is 500.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # The name of queried API keys.
    member name_query : ::String, "nameQuery", ignore_serialize: true, http: {location: :query, wire: "name"}

    # The identifier of a customer in Amazon Web Services Marketplace or an
    # external system, such as a developer portal.
    member customer_id : ::String, "customerId", ignore_serialize: true, http: {location: :query, wire: "customerId"}

    # A boolean flag to specify whether (`true`) or not (`false`) the result
    # contains key values.
    member include_values : ::Bool, "includeValues", ignore_serialize: true, http: {location: :query, wire: "includeValues"}

    define_shape_methods
  end

  # Request to describe an existing Authorizer resource.
  class GetAuthorizerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The identifier of the Authorizer resource.
    member authorizer_id : ::String, "authorizerId", ignore_serialize: true, required: true, http: {location: :label, wire: "authorizerId"}

    define_shape_methods
  end

  # Request to describe an existing Authorizers resource.
  class GetAuthorizersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    # The maximum number of returned results per page. The default value is
    # 25 and the maximum value is 500.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    define_shape_methods
  end

  # Request to describe a BasePathMapping resource.
  class GetBasePathMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain name of the BasePathMapping resource to be described.
    member domain_name : ::String, "domainName", ignore_serialize: true, required: true, http: {location: :label, wire: "domainName"}

    # The identifier for the domain name resource. Supported only for
    # private custom domain names.
    member domain_name_id : ::String, "domainNameId", ignore_serialize: true, http: {location: :query, wire: "domainNameId"}

    # **Required.**
    # The base path name that callers of the API must provide as part of the
    # URL after the domain name. This value must be unique for all of the
    # mappings across a single API. Specify '(none)' if you do not want
    # callers to specify any base path name after the domain name.
    member base_path : ::String, "basePath", ignore_serialize: true, required: true, http: {location: :label, wire: "basePath"}

    define_shape_methods
  end

  # A request to get information about a collection of BasePathMapping
  # resources.
  class GetBasePathMappingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain name of a BasePathMapping resource.
    member domain_name : ::String, "domainName", ignore_serialize: true, required: true, http: {location: :label, wire: "domainName"}

    # The identifier for the domain name resource. Supported only for
    # private custom domain names.
    member domain_name_id : ::String, "domainNameId", ignore_serialize: true, http: {location: :query, wire: "domainNameId"}

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    # The maximum number of returned results per page. The default value is
    # 25 and the maximum value is 500.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    define_shape_methods
  end

  # A request to get information about the current ClientCertificate
  # resource.
  class GetClientCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the ClientCertificate resource to be described.
    member client_certificate_id : ::String, "clientCertificateId", ignore_serialize: true, required: true, http: {location: :label, wire: "clientCertificateId"}

    define_shape_methods
  end

  # A request to get information about a collection of ClientCertificate
  # resources.
  class GetClientCertificatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    # The maximum number of returned results per page. The default value is
    # 25 and the maximum value is 500.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    define_shape_methods
  end

  # Requests API Gateway to get information about a Deployment resource.
  class GetDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The identifier of the Deployment resource to get information about.
    member deployment_id : ::String, "deploymentId", ignore_serialize: true, required: true, http: {location: :label, wire: "deploymentId"}

    # A query parameter to retrieve the specified embedded resources of the
    # returned Deployment resource in the response. In a REST API call, this
    # `embed` parameter value is a list of comma-separated strings, as in
    # `GET
    # /restapis/{restapi_id}/deployments/{deployment_id}?embed=var1,var2`.
    # The SDK and other platform-dependent libraries might use a different
    # format for the list. Currently, this request supports only retrieval
    # of the embedded API summary this way. Hence, the parameter value must
    # be a single-valued list containing only the `"apisummary"` string. For
    # example, `GET
    # /restapis/{restapi_id}/deployments/{deployment_id}?embed=apisummary`.
    member embed : ::Array(::String), "embed", ignore_serialize: true, http: {location: :query, wire: "embed", list: true}

    define_shape_methods
  end

  # Requests API Gateway to get information about a Deployments collection.
  class GetDeploymentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    # The maximum number of returned results per page. The default value is
    # 25 and the maximum value is 500.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    define_shape_methods
  end

  # Gets a specified documentation part of a given API.
  class GetDocumentationPartRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The string identifier of the associated RestApi.
    member documentation_part_id : ::String, "documentationPartId", ignore_serialize: true, required: true, http: {location: :label, wire: "documentationPartId"}

    define_shape_methods
  end

  # Gets the documentation parts of an API. The result may be filtered by
  # the type, name, or path of API entities (targets).
  class GetDocumentationPartsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # The type of API entities of the to-be-retrieved documentation parts.
    member type_ : (AWS::APIGateway::DocumentationPartType | ::String), "type", converter: AWS::APIGateway::Converters::DocumentationPartType, ignore_serialize: true, http: {location: :query, wire: "type"}

    # The name of API entities of the to-be-retrieved documentation parts.
    member name_query : ::String, "nameQuery", ignore_serialize: true, http: {location: :query, wire: "name"}

    # The path of API entities of the to-be-retrieved documentation parts.
    member path : ::String, "path", ignore_serialize: true, http: {location: :query, wire: "path"}

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    # The maximum number of returned results per page. The default value is
    # 25 and the maximum value is 500.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # The status of the API documentation parts to retrieve. Valid values
    # are `DOCUMENTED` for retrieving DocumentationPart resources with
    # content and `UNDOCUMENTED` for DocumentationPart resources without
    # content.
    member location_status : (AWS::APIGateway::LocationStatusType | ::String), "locationStatus", converter: AWS::APIGateway::Converters::LocationStatusType, ignore_serialize: true, http: {location: :query, wire: "locationStatus"}

    define_shape_methods
  end

  # Gets a documentation snapshot of an API.
  class GetDocumentationVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The version identifier of the to-be-retrieved documentation snapshot.
    member documentation_version : ::String, "documentationVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "documentationVersion"}

    define_shape_methods
  end

  # Gets the documentation versions of an API.
  class GetDocumentationVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    # The maximum number of returned results per page. The default value is
    # 25 and the maximum value is 500.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    define_shape_methods
  end

  class GetDomainNameAccessAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    # The maximum number of returned results per page. The default value is
    # 25 and the maximum value is 500.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # The owner of the domain name access association. Use `SELF` to only
    # list the domain name access associations owned by your own account.
    # Use `OTHER_ACCOUNTS` to list the domain name access associations with
    # your private custom domain names that are owned by other Amazon Web
    # Services accounts.
    member resource_owner : (AWS::APIGateway::ResourceOwner | ::String), "resourceOwner", converter: AWS::APIGateway::Converters::ResourceOwner, ignore_serialize: true, http: {location: :query, wire: "resourceOwner"}

    define_shape_methods
  end

  # Request to get the name of a DomainName resource.
  class GetDomainNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the DomainName resource.
    member domain_name : ::String, "domainName", ignore_serialize: true, required: true, http: {location: :label, wire: "domainName"}

    # The identifier for the domain name resource. Required for private
    # custom domain names.
    member domain_name_id : ::String, "domainNameId", ignore_serialize: true, http: {location: :query, wire: "domainNameId"}

    define_shape_methods
  end

  # Request to describe a collection of DomainName resources.
  class GetDomainNamesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    # The maximum number of returned results per page. The default value is
    # 25 and the maximum value is 500.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # The owner of the domain name access association.
    member resource_owner : (AWS::APIGateway::ResourceOwner | ::String), "resourceOwner", converter: AWS::APIGateway::Converters::ResourceOwner, ignore_serialize: true, http: {location: :query, wire: "resourceOwner"}

    define_shape_methods
  end

  # Request a new export of a RestApi for a particular Stage.
  class GetExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The name of the Stage that will be exported.
    member stage_name : ::String, "stageName", ignore_serialize: true, required: true, http: {location: :label, wire: "stageName"}

    # **Required.**
    # The type of export. Acceptable values are 'oas30' for OpenAPI 3.0.x
    # and 'swagger' for Swagger/OpenAPI 2.0.
    member export_type : ::String, "exportType", ignore_serialize: true, required: true, http: {location: :label, wire: "exportType"}

    # A key-value map of query string parameters that specify properties of
    # the export, depending on the requested `exportType`. For `exportType`
    # `oas30` and `swagger`, any combination of the following parameters are
    # supported: `extensions='integrations'` or `extensions='apigateway'`
    # will export the API with x-amazon-apigateway-integration extensions.
    # `extensions='authorizers'` will export the API with
    # x-amazon-apigateway-authorizer extensions. `postman` will export the
    # API with Postman extensions, allowing for import to the Postman tool
    member parameters : ::Hash(::String, ::String), "parameters", ignore_serialize: true, http: {location: :query_params}

    # The content-type of the export, for example `application/json`.
    # Currently `application/json` and `application/yaml` are supported for
    # `exportType` of`oas30` and `swagger`. This should be specified in the
    # `Accept` header for direct API requests.
    member accepts : ::String, "accepts", ignore_serialize: true, http: {location: :header, wire: "Accept"}

    define_shape_methods
  end

  # Gets a GatewayResponse of a specified response type on the given
  # RestApi.
  class GetGatewayResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The response type of the associated GatewayResponse.
    member response_type : (AWS::APIGateway::GatewayResponseType | ::String), "responseType", converter: AWS::APIGateway::Converters::GatewayResponseType, ignore_serialize: true, required: true, http: {location: :label, wire: "responseType"}

    define_shape_methods
  end

  # Gets the GatewayResponses collection on the given RestApi. If an API
  # developer has not added any definitions for gateway responses, the
  # result will be the API Gateway-generated default GatewayResponses
  # collection for the supported response types.
  class GetGatewayResponsesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # The current pagination position in the paged result set. The
    # GatewayResponse collection does not support pagination and the
    # position does not apply here.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    # The maximum number of returned results per page. The default value is
    # 25 and the maximum value is 500. The GatewayResponses collection does
    # not support pagination and the limit does not apply here.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    define_shape_methods
  end

  # Represents a request to get the integration configuration.
  class GetIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # Specifies a get integration request's resource identifier
    member resource_id : ::String, "resourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceId"}

    # **Required.**
    # Specifies a get integration request's HTTP method.
    member http_method : ::String, "httpMethod", ignore_serialize: true, required: true, http: {location: :label, wire: "httpMethod"}

    define_shape_methods
  end

  # Represents a get integration response request.
  class GetIntegrationResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # Specifies a get integration response request's resource identifier.
    member resource_id : ::String, "resourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceId"}

    # **Required.**
    # Specifies a get integration response request's HTTP method.
    member http_method : ::String, "httpMethod", ignore_serialize: true, required: true, http: {location: :label, wire: "httpMethod"}

    # **Required.**
    # Specifies a get integration response request's status code.
    member status_code : ::String, "statusCode", ignore_serialize: true, required: true, http: {location: :label, wire: "statusCode"}

    define_shape_methods
  end

  # Request to describe an existing Method resource.
  class GetMethodRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The Resource identifier for the Method resource.
    member resource_id : ::String, "resourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceId"}

    # **Required.**
    # Specifies the method request's HTTP method type.
    member http_method : ::String, "httpMethod", ignore_serialize: true, required: true, http: {location: :label, wire: "httpMethod"}

    define_shape_methods
  end

  # Request to describe a MethodResponse resource.
  class GetMethodResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The Resource identifier for the MethodResponse resource.
    member resource_id : ::String, "resourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceId"}

    # **Required.**
    # The HTTP verb of the Method resource.
    member http_method : ::String, "httpMethod", ignore_serialize: true, required: true, http: {location: :label, wire: "httpMethod"}

    # **Required.**
    # The status code for the MethodResponse resource.
    member status_code : ::String, "statusCode", ignore_serialize: true, required: true, http: {location: :label, wire: "statusCode"}

    define_shape_methods
  end

  # Request to list information about a model in an existing RestApi
  # resource.
  class GetModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The RestApi identifier under which the Model exists.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The name of the model as an identifier.
    member model_name : ::String, "modelName", ignore_serialize: true, required: true, http: {location: :label, wire: "modelName"}

    # A query parameter of a Boolean value to resolve (`true`) all external
    # model references and returns a flattened model schema or not (`false`)
    # The default is `false`.
    member flatten : ::Bool, "flatten", ignore_serialize: true, http: {location: :query, wire: "flatten"}

    define_shape_methods
  end

  # Request to generate a sample mapping template used to transform the
  # payload.
  class GetModelTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The name of the model for which to generate a template.
    member model_name : ::String, "modelName", ignore_serialize: true, required: true, http: {location: :label, wire: "modelName"}

    define_shape_methods
  end

  # Request to list existing Models defined for a RestApi resource.
  class GetModelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    # The maximum number of returned results per page. The default value is
    # 25 and the maximum value is 500.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    define_shape_methods
  end

  # Gets a RequestValidator of a given RestApi.
  class GetRequestValidatorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The identifier of the RequestValidator to be retrieved.
    member request_validator_id : ::String, "requestValidatorId", ignore_serialize: true, required: true, http: {location: :label, wire: "requestValidatorId"}

    define_shape_methods
  end

  # Gets the RequestValidators collection of a given RestApi.
  class GetRequestValidatorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    # The maximum number of returned results per page. The default value is
    # 25 and the maximum value is 500.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    define_shape_methods
  end

  # Request to list information about a resource.
  class GetResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The identifier for the Resource resource.
    member resource_id : ::String, "resourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceId"}

    # A query parameter to retrieve the specified resources embedded in the
    # returned Resource representation in the response. This `embed`
    # parameter value is a list of comma-separated strings. Currently, the
    # request supports only retrieval of the embedded Method resources this
    # way. The query parameter value must be a single-valued list and
    # contain the `"methods"` string. For example, `GET
    # /restapis/{restapi_id}/resources/{resource_id}?embed=methods`.
    member embed : ::Array(::String), "embed", ignore_serialize: true, http: {location: :query, wire: "embed", list: true}

    define_shape_methods
  end

  # Request to list information about a collection of resources.
  class GetResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    # The maximum number of returned results per page. The default value is
    # 25 and the maximum value is 500.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # A query parameter used to retrieve the specified resources embedded in
    # the returned Resources resource in the response. This `embed`
    # parameter value is a list of comma-separated strings. Currently, the
    # request supports only retrieval of the embedded Method resources this
    # way. The query parameter value must be a single-valued list and
    # contain the `"methods"` string. For example, `GET
    # /restapis/{restapi_id}/resources?embed=methods`.
    member embed : ::Array(::String), "embed", ignore_serialize: true, http: {location: :query, wire: "embed", list: true}

    define_shape_methods
  end

  # The GET request to list an existing RestApi defined for your collection.
  class GetRestApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    define_shape_methods
  end

  # The GET request to list existing RestApis defined for your collection.
  class GetRestApisRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    # The maximum number of returned results per page. The default value is
    # 25 and the maximum value is 500.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    define_shape_methods
  end

  # Request a new generated client SDK for a RestApi and Stage.
  class GetSdkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The name of the Stage that the SDK will use.
    member stage_name : ::String, "stageName", ignore_serialize: true, required: true, http: {location: :label, wire: "stageName"}

    # **Required.**
    # The language for the generated SDK. Currently `java`, `javascript`,
    # `android`, `objectivec` (for iOS), `swift` (for iOS), and `ruby` are
    # supported.
    member sdk_type : ::String, "sdkType", ignore_serialize: true, required: true, http: {location: :label, wire: "sdkType"}

    # A string-to-string key-value map of query parameters
    # `sdkType`-dependent properties of the SDK. For `sdkType` of
    # `objectivec` or `swift`, a parameter named `classPrefix` is required.
    # For `sdkType` of `android`, parameters named `groupId`, `artifactId`,
    # `artifactVersion`, and `invokerPackage` are required. For `sdkType` of
    # `java`, parameters named `serviceName` and `javaPackageName` are
    # required.
    member parameters : ::Hash(::String, ::String), "parameters", ignore_serialize: true, http: {location: :query_params}

    define_shape_methods
  end

  # Get an SdkType instance.
  class GetSdkTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the queried SdkType instance.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  # Get the SdkTypes collection.
  class GetSdkTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    # The maximum number of returned results per page. The default value is
    # 25 and the maximum value is 500.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    define_shape_methods
  end

  # Requests API Gateway to get information about a Stage resource.
  class GetStageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The name of the Stage resource to get information about.
    member stage_name : ::String, "stageName", ignore_serialize: true, required: true, http: {location: :label, wire: "stageName"}

    define_shape_methods
  end

  # Requests API Gateway to get information about one or more Stage
  # resources.
  class GetStagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # The stages' deployment identifiers.
    member deployment_id : ::String, "deploymentId", ignore_serialize: true, http: {location: :query, wire: "deploymentId"}

    define_shape_methods
  end

  # Gets the Tags collection for a given resource.
  class GetTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of a resource that can be tagged.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # (Not currently supported) The current pagination position in the paged
    # result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    # (Not currently supported) The maximum number of returned results per
    # page. The default value is 25 and the maximum value is 500.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    define_shape_methods
  end

  # The GET request to get a usage plan key of a given key identifier.
  class GetUsagePlanKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Id of the UsagePlan resource representing the usage plan
    # containing the to-be-retrieved UsagePlanKey resource representing a
    # plan customer.
    member usage_plan_id : ::String, "usagePlanId", ignore_serialize: true, required: true, http: {location: :label, wire: "usagePlanId"}

    # **Required.**
    # The key Id of the to-be-retrieved UsagePlanKey resource representing a
    # plan customer.
    member key_id : ::String, "keyId", ignore_serialize: true, required: true, http: {location: :label, wire: "keyId"}

    define_shape_methods
  end

  # The GET request to get all the usage plan keys representing the API keys
  # added to a specified usage plan.
  class GetUsagePlanKeysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Id of the UsagePlan resource representing the usage plan
    # containing the to-be-retrieved UsagePlanKey resource representing a
    # plan customer.
    member usage_plan_id : ::String, "usagePlanId", ignore_serialize: true, required: true, http: {location: :label, wire: "usagePlanId"}

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    # The maximum number of returned results per page. The default value is
    # 25 and the maximum value is 500.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # A query parameter specifying the name of the to-be-returned usage plan
    # keys.
    member name_query : ::String, "nameQuery", ignore_serialize: true, http: {location: :query, wire: "name"}

    define_shape_methods
  end

  # The GET request to get a usage plan of a given plan identifier.
  class GetUsagePlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the UsagePlan resource to be retrieved.
    member usage_plan_id : ::String, "usagePlanId", ignore_serialize: true, required: true, http: {location: :label, wire: "usagePlanId"}

    define_shape_methods
  end

  # The GET request to get all the usage plans of the caller's account.
  class GetUsagePlansRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    # The identifier of the API key associated with the usage plans.
    member key_id : ::String, "keyId", ignore_serialize: true, http: {location: :query, wire: "keyId"}

    # The maximum number of returned results per page. The default value is
    # 25 and the maximum value is 500.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    define_shape_methods
  end

  # The GET request to get the usage data of a usage plan in a specified
  # time interval.
  class GetUsageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Id of the usage plan associated with the usage data.
    member usage_plan_id : ::String, "usagePlanId", ignore_serialize: true, required: true, http: {location: :label, wire: "usagePlanId"}

    # The Id of the API key associated with the resultant usage data.
    member key_id : ::String, "keyId", ignore_serialize: true, http: {location: :query, wire: "keyId"}

    # **Required.**
    # The starting date (e.g., 2016-01-01) of the usage data.
    member start_date : ::String, "startDate", ignore_serialize: true, required: true, http: {location: :query, wire: "startDate"}

    # **Required.**
    # The ending date (e.g., 2016-12-31) of the usage data.
    member end_date : ::String, "endDate", ignore_serialize: true, required: true, http: {location: :query, wire: "endDate"}

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    # The maximum number of returned results per page. The default value is
    # 25 and the maximum value is 500.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    define_shape_methods
  end

  # Gets a specified VPC link under the caller's account in a region.
  class GetVpcLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the VpcLink. It is used in an Integration to
    # reference this VpcLink.
    member vpc_link_id : ::String, "vpcLinkId", ignore_serialize: true, required: true, http: {location: :label, wire: "vpcLinkId"}

    define_shape_methods
  end

  # Gets the VpcLinks collection under the caller's account in a selected
  # region.
  class GetVpcLinksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    # The maximum number of returned results per page. The default value is
    # 25 and the maximum value is 500.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    define_shape_methods
  end

  # The POST request to import API keys from an external source, such as a
  # CSV-formatted file.
  class ImportApiKeysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The payload of the POST request to import API keys. For the payload
    # format, see API Key File Format.
    member body : ::Bytes, "body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, required: true, http: {location: :payload, payload: :blob}

    # **Required.**
    # A query parameter to specify the input format to imported API keys.
    # Currently, only the `csv` format is supported.
    member format : (AWS::APIGateway::ApiKeysFormat | ::String), "format", converter: AWS::APIGateway::Converters::ApiKeysFormat, ignore_serialize: true, required: true, http: {location: :query, wire: "format"}

    # A query parameter to indicate whether to rollback ApiKey importation
    # (`true`) or not (`false`) when error is encountered.
    member fail_on_warnings : ::Bool, "failOnWarnings", ignore_serialize: true, http: {location: :query, wire: "failonwarnings"}

    define_shape_methods
  end

  # Import documentation parts from an external (e.g., OpenAPI) definition
  # file.
  class ImportDocumentationPartsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # A query parameter to indicate whether to overwrite (`overwrite`) any
    # existing DocumentationParts definition or to merge (`merge`) the new
    # definition into the existing one. The default value is `merge`.
    member mode : (AWS::APIGateway::PutMode | ::String), "mode", converter: AWS::APIGateway::Converters::PutMode, ignore_serialize: true, http: {location: :query, wire: "mode"}

    # A query parameter to specify whether to rollback the documentation
    # importation (`true`) or not (`false`) when a warning is encountered.
    # The default value is `false`.
    member fail_on_warnings : ::Bool, "failOnWarnings", ignore_serialize: true, http: {location: :query, wire: "failonwarnings"}

    # **Required.**
    # Raw byte array representing the to-be-imported documentation parts. To
    # import from an OpenAPI file, this is a JSON object.
    member body : ::Bytes, "body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, required: true, http: {location: :payload, payload: :blob}

    define_shape_methods
  end

  # A POST request to import an API to API Gateway using an input of an API
  # definition file.
  class ImportRestApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A query parameter to indicate whether to rollback the API creation
    # (`true`) or not (`false`) when a warning is encountered. The default
    # value is `false`.
    member fail_on_warnings : ::Bool, "failOnWarnings", ignore_serialize: true, http: {location: :query, wire: "failonwarnings"}

    # A key-value map of context-specific query string parameters specifying
    # the behavior of different API importing operations. The following
    # shows operation-specific parameters and their supported values.
    #
    # To exclude DocumentationParts from the import, set `parameters` as
    # `ignore=documentation`.
    #
    # To configure the endpoint type, set `parameters` as
    # `endpointConfigurationTypes=EDGE`,
    # `endpointConfigurationTypes=REGIONAL`, or
    # `endpointConfigurationTypes=PRIVATE`. The default endpoint type is
    # `EDGE`.
    #
    # To handle imported `basepath`, set `parameters` as `basepath=ignore`,
    # `basepath=prepend` or `basepath=split`.
    member parameters : ::Hash(::String, ::String), "parameters", ignore_serialize: true, http: {location: :query_params}

    # **Required.**
    # The POST request body containing external API definitions. Currently,
    # only OpenAPI definition JSON/YAML files are supported. The maximum
    # size of the API definition file is 6MB.
    member body : ::Bytes, "body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, required: true, http: {location: :payload, payload: :blob}

    define_shape_methods
  end

  # Represents an `HTTP`, `HTTP_PROXY`, `AWS`, `AWS_PROXY`, or Mock
  # integration.
  class Integration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies an API method integration type. The valid value is one of
    # the following:
    #
    # For the HTTP and HTTP proxy integrations, each integration can specify
    # a protocol (`http/https`), port and path. Standard 80 and 443 ports
    # are supported as well as custom ports above 1024. An HTTP or HTTP
    # proxy integration with a `connectionType` of `VPC_LINK` is referred to
    # as a private integration and uses a VpcLink to connect API Gateway to
    # a network load balancer of a VPC.
    member type_ : (AWS::APIGateway::IntegrationType | ::String), "type", converter: AWS::APIGateway::Converters::IntegrationType

    # Specifies the integration's HTTP method type. For the Type property,
    # if you specify `MOCK`, this property is optional. For Lambda
    # integrations, you must set the integration method to `POST`. For all
    # other types, you must specify this property.
    member http_method : ::String, "httpMethod"

    # Specifies Uniform Resource Identifier (URI) of the integration
    # endpoint.
    #
    # For `HTTP` or `HTTP_PROXY` integrations, the URI must be a fully
    # formed, encoded HTTP(S) URL 	 according to the RFC-3986 specification
    # for standard integrations. If `connectionType` is `VPC_LINK` specify
    # the Network Load Balancer DNS name. For `AWS` or `AWS_PROXY`
    # integrations, the URI is of the form
    # `arn:aws:apigateway:{region}:{subdomain.service|service}:path|action/{service_api}`.
    # Here, {Region} is the API Gateway region (e.g., us-east-1); {service}
    # is the name of the integrated Amazon Web Services service (e.g., s3);
    # and {subdomain} is a designated subdomain supported by certain Amazon
    # Web Services service for fast host-name lookup. action can be used for
    # an Amazon Web Services service action-based API, using an
    # Action={name}&{p1}={v1}&p2={v2}... query string. The ensuing
    # {service_api} refers to a supported action {name} plus any required
    # input parameters. Alternatively, path can be used for an Amazon Web
    # Services service path-based API. The ensuing service_api refers to the
    # path to an Amazon Web Services service resource, including the region
    # of the integrated Amazon Web Services service, if applicable. For
    # example, for integration with the S3 API of GetObject, the uri can be
    # either
    # `arn:aws:apigateway:us-west-2:s3:action/GetObject&Bucket={bucket}&Key={key}`
    # or `arn:aws:apigateway:us-west-2:s3:path/{bucket}/{key}`
    member uri : ::String, "uri"

    # The type of the network connection to the integration endpoint. The
    # valid value is `INTERNET` for connections through the public routable
    # internet or `VPC_LINK` for private connections between API Gateway and
    # a network load balancer in a VPC. The default value is `INTERNET`.
    member connection_type : (AWS::APIGateway::ConnectionType | ::String), "connectionType", converter: AWS::APIGateway::Converters::ConnectionType

    # The ID of the VpcLink used for the integration when
    # `connectionType=VPC_LINK` and undefined, otherwise.
    member connection_id : ::String, "connectionId"

    # Specifies the credentials required for the integration, if any. For
    # Amazon Web Services integrations, three options are available. To
    # specify an IAM Role for API Gateway to assume, use the role's Amazon
    # Resource Name (ARN). To require that the caller's identity be passed
    # through from the request, specify the string
    # `arn:aws:iam::\*:user/\*`. To use resource-based permissions on
    # supported Amazon Web Services services, specify null.
    member credentials : ::String, "credentials"

    # A key-value map specifying request parameters that are passed from the
    # method request to the back end. The key is an integration request
    # parameter name and the associated value is a method request parameter
    # value or static value that must be enclosed within single quotes and
    # pre-encoded as required by the back end. The method request parameter
    # value must match the pattern of `method.request.{location}.{name}`,
    # where `location` is `querystring`, `path`, or `header` and `name` must
    # be a valid and unique method request parameter name.
    member request_parameters : ::Hash(::String, ::String), "requestParameters"

    # Represents a map of Velocity templates that are applied on the request
    # payload based on the value of the Content-Type header sent by the
    # client. The content type value is the key in this map, and the
    # template (as a String) is the value.
    member request_templates : ::Hash(::String, ::String), "requestTemplates"

    # Specifies how the method request body of an unmapped content type will
    # be passed through the integration request to the back end without
    # transformation. A content type is unmapped if no mapping template is
    # defined in the integration or the content type does not match any of
    # the mapped content types, as specified in `requestTemplates`. The
    # valid value is one of the following: `WHEN_NO_MATCH`: passes the
    # method request body through the integration request to the back end
    # without transformation when the method request content type does not
    # match any content type associated with the mapping templates defined
    # in the integration request. `WHEN_NO_TEMPLATES`: passes the method
    # request body through the integration request to the back end without
    # transformation when no mapping template is defined in the integration
    # request. If a template is defined when this option is selected, the
    # method request of an unmapped content-type will be rejected with an
    # HTTP 415 Unsupported Media Type response. `NEVER`: rejects the method
    # request with an HTTP 415 Unsupported Media Type response when either
    # the method request content type does not match any content type
    # associated with the mapping templates defined in the integration
    # request or no mapping template is defined in the integration request.
    member passthrough_behavior : ::String, "passthroughBehavior"

    # Specifies how to handle request payload content type conversions.
    # Supported values are `CONVERT_TO_BINARY` and `CONVERT_TO_TEXT`, with
    # the following behaviors:
    #
    # If this property is not defined, the request payload will be passed
    # through from the method request to integration request without
    # modification, provided that the `passthroughBehavior` is configured to
    # support payload pass-through.
    member content_handling : (AWS::APIGateway::ContentHandlingStrategy | ::String), "contentHandling", converter: AWS::APIGateway::Converters::ContentHandlingStrategy

    # Custom timeout between 50 and 29,000 milliseconds. The default value
    # is 29,000 milliseconds or 29 seconds. You can increase the default
    # value to longer than 29 seconds for Regional or private APIs only.
    member timeout_in_millis : ::Int32, "timeoutInMillis", default: 0

    # Specifies a group of related cached parameters. By default, API
    # Gateway uses the resource ID as the `cacheNamespace`. You can specify
    # the same `cacheNamespace` across resources to return the same cached
    # data for requests to different resources.
    member cache_namespace : ::String, "cacheNamespace"

    # A list of request parameters whose values API Gateway caches. To be
    # valid values for `cacheKeyParameters`, these parameters must also be
    # specified for Method `requestParameters`.
    member cache_key_parameters : ::Array(::String), "cacheKeyParameters"

    # Specifies the integration's responses.
    member integration_responses : ::Hash(::String, AWS::APIGateway::IntegrationResponse), "integrationResponses"

    # Specifies the TLS configuration for an integration.
    member tls_config : AWS::APIGateway::TlsConfig, "tlsConfig"

    # The response transfer mode of the integration.
    member response_transfer_mode : (AWS::APIGateway::ResponseTransferMode | ::String), "responseTransferMode", converter: AWS::APIGateway::Converters::ResponseTransferMode

    # The ALB or NLB ARN to send the request to.
    member integration_target : ::String, "integrationTarget"

    define_shape_methods
  end

  # Represents an integration response. The status code must map to an
  # existing MethodResponse, and parameters and templates can be used to
  # transform the back-end response.
  class IntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the status code that is used to map the integration response
    # to an existing MethodResponse.
    member status_code : ::String, "statusCode"

    # Specifies the regular expression (regex) pattern used to choose an
    # integration response based on the response from the back end. For
    # example, if the success response returns nothing and the error
    # response returns some string, you could use the `.+` regex to match
    # error response. However, make sure that the error response does not
    # contain any newline (`\n`) character in such cases. If the back end is
    # an Lambda function, the Lambda function error header is matched. For
    # all other HTTP and Amazon Web Services back ends, the HTTP status code
    # is matched.
    member selection_pattern : ::String, "selectionPattern"

    # A key-value map specifying response parameters that are passed to the
    # method response from the back end. The key is a method response header
    # parameter name and the mapped value is an integration response header
    # value, a static value enclosed within a pair of single quotes, or a
    # JSON expression from the integration response body. The mapping key
    # must match the pattern of `method.response.header.{name}`, where
    # `name` is a valid and unique header name. The mapped non-static value
    # must match the pattern of `integration.response.header.{name}` or
    # `integration.response.body.{JSON-expression}`, where `name` is a valid
    # and unique response header name and `JSON-expression` is a valid JSON
    # expression without the `$` prefix.
    member response_parameters : ::Hash(::String, ::String), "responseParameters"

    # Specifies the templates used to transform the integration response
    # body. Response templates are represented as a key/value map, with a
    # content-type as the key and a template as the value.
    member response_templates : ::Hash(::String, ::String), "responseTemplates"

    # Specifies how to handle response payload content type conversions.
    # Supported values are `CONVERT_TO_BINARY` and `CONVERT_TO_TEXT`, with
    # the following behaviors:
    #
    # If this property is not defined, the response payload will be passed
    # through from the integration response to the method response without
    # modification.
    member content_handling : (AWS::APIGateway::ContentHandlingStrategy | ::String), "contentHandling", converter: AWS::APIGateway::Converters::ContentHandlingStrategy

    define_shape_methods
  end

  # The integration type. The valid value is `HTTP` for integrating an API
  # method with an HTTP backend; `AWS` with any Amazon Web Services service
  # endpoints; `MOCK` for testing without actually invoking the backend;
  # `HTTP_PROXY` for integrating with the HTTP proxy integration;
  # `AWS_PROXY` for integrating with the Lambda proxy integration.
  ::AWS::Core.define_aws_enum(::AWS::APIGateway::IntegrationType, IntegrationType,
    {Http, "HTTP", ""},
    {Aws, "AWS", ""},
    {Mock, "MOCK", ""},
    {HttpProxy, "HTTP_PROXY", ""},
    {AwsProxy, "AWS_PROXY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::APIGateway::IpAddressType, IpAddressType,
    {Ipv4, "ipv4", ""},
    {Dualstack, "dualstack", ""},
  )

  # An additional claim rule for an issuer.
  class JwtAdditionalClaim
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the claim to check. The value cannot be empty and cannot
    # be `iss`, `aud`, `exp`, `nbf`, `iat`, `scope`, or `scp`.
    member claim_name : ::String, "claimName", required: true

    # **Required.**
    # The format of the claim value. The only valid value is
    # `SINGLE_STRING`.
    member format : (AWS::APIGateway::JwtClaimFormat | ::String), "format", converter: AWS::APIGateway::Converters::JwtClaimFormat, required: true

    # Specifies whether the claim must be present in the token. Defaults to
    # `false`. When `true`, the token must contain the claim.
    member required : ::Bool, "required", default: false

    # The accepted value for the claim. The value cannot be empty. When a
    # value is specified, the claim must match it exactly, and the match is
    # case-sensitive. When no value is specified, the claim only has to be
    # present.
    member expected_values : ::Array(::String), "expectedValues"

    define_shape_methods
  end

  # The format of an additional claim value. The only valid value is
  # `SINGLE_STRING`.
  ::AWS::Core.define_aws_enum(::AWS::APIGateway::JwtClaimFormat, JwtClaimFormat,
    {SingleString, "SINGLE_STRING", ""},
  )

  # The JWT configuration returned for a JWT authorizer.
  class JwtConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The trusted issuers configured for the authorizer.
    member issuers : ::Array(AWS::APIGateway::JwtIssuer), "issuers"

    # The signing algorithms configured for the authorizer.
    member default_algorithms : ::Array((AWS::APIGateway::JwtSigningAlgorithm | ::String)), "defaultAlgorithms", converter: ::JSON::ArrayConverter(AWS::APIGateway::Converters::JwtSigningAlgorithm)

    define_shape_methods
  end

  # The JWT configuration supplied for a JWT authorizer.
  class JwtConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The issuers that the authorizer trusts. Issuer URLs must be unique.
    member issuers : ::Array(AWS::APIGateway::JwtIssuerInput), "issuers", required: true

    # **Required.**
    # The signing algorithms that the authorizer accepts, applied to every
    # issuer. Valid values are `RS256`, `RS384`, `RS512`, `ES256`, `ES384`,
    # and `ES512`.
    member default_algorithms : ::Array((AWS::APIGateway::JwtSigningAlgorithm | ::String)), "defaultAlgorithms", converter: ::JSON::ArrayConverter(AWS::APIGateway::Converters::JwtSigningAlgorithm), required: true

    define_shape_methods
  end

  # A trusted issuer in the returned JWT configuration.
  class JwtIssuer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The OpenID Connect (OIDC) issuer URL.
    member issuer : ::String, "issuer"

    # The audiences that the issuer can issue tokens for.
    member audiences : ::Array(::String), "audiences"

    # The additional claim rules configured for this issuer.
    member additional_claims : ::Array(AWS::APIGateway::JwtAdditionalClaim), "additionalClaims"

    # The JSON Web Key Set (JWKS) URI that API Gateway resolved from the
    # issuer's OpenID Connect discovery document. This value is read-only
    # and cannot be set.
    member jwks_uri : ::String, "jwksUri"

    define_shape_methods
  end

  # A trusted issuer in the JWT configuration.
  class JwtIssuerInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The OpenID Connect (OIDC) issuer URL. The value must be an absolute
    # `https` URL that includes a host and has no user information, query,
    # or fragment. It must exactly match the `iss` claim of the token, and
    # the issuer's OIDC discovery document must name this exact issuer.
    member issuer : ::String, "issuer", required: true

    # **Required.**
    # The audiences that the issuer can issue tokens for. None can be empty.
    # The token's `aud` claim must contain at least one of these values.
    member audiences : ::Array(::String), "audiences", required: true

    # The additional claim rules for this issuer. Claim names must be unique
    # within the issuer.
    member additional_claims : ::Array(AWS::APIGateway::JwtAdditionalClaim), "additionalClaims"

    define_shape_methods
  end

  # A JSON Web Signature (JWS) signing algorithm. Valid values are `RS256`,
  # `RS384`, `RS512`, `ES256`, `ES384`, and `ES512`. HMAC (`HS256`, `HS384`,
  # `HS512`) and `none` are not valid values.
  ::AWS::Core.define_aws_enum(::AWS::APIGateway::JwtSigningAlgorithm, JwtSigningAlgorithm,
    {Rs256, "RS256", ""},
    {Rs384, "RS384", ""},
    {Rs512, "RS512", ""},
    {Es256, "ES256", ""},
    {Es384, "ES384", ""},
    {Es512, "ES512", ""},
  )

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member retry_after_seconds : ::String, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    member message : ::String, "message"

    define_shape_methods
  end

  # The request exceeded the rate limit. Retry after the specified time
  # period.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message", http: true
  end

  ::AWS::Core.define_aws_enum(::AWS::APIGateway::LocationStatusType, LocationStatusType,
    {Documented, "DOCUMENTED", ""},
    {Undocumented, "UNDOCUMENTED", ""},
  )

  # Represents a client-facing interface by which the client calls the API
  # to access back-end resources. A Method resource is integrated with an
  # Integration resource. Both consist of a request and one or more
  # responses. The method request takes the client input that is passed to
  # the back end through the integration request. A method response returns
  # the output from the back end to the client through an integration
  # response. A method request is embodied in a Method resource, whereas an
  # integration request is embodied in an Integration resource. On the other
  # hand, a method response is represented by a MethodResponse resource,
  # whereas an integration response is represented by an IntegrationResponse
  # resource.
  class Method
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The method's HTTP verb.
    member http_method : ::String, "httpMethod"

    # The method's authorization type. Valid values are `NONE` for open
    # access, `AWS_IAM` for using Amazon Web Services IAM permissions,
    # `CUSTOM` for using a custom authorizer, `COGNITO_USER_POOLS` for using
    # a Cognito user pool, or `JWT` for using a JWT authorizer.
    member authorization_type : ::String, "authorizationType"

    # The identifier of an Authorizer to use on this method. The
    # `authorizationType` must be `CUSTOM`.
    member authorizer_id : ::String, "authorizerId"

    # A boolean flag specifying whether a valid ApiKey is required to invoke
    # this method.
    member api_key_required : ::Bool, "apiKeyRequired"

    # The identifier of a RequestValidator for request validation.
    member request_validator_id : ::String, "requestValidatorId"

    # A human-friendly operation identifier for the method. For example, you
    # can assign the `operationName` of `ListPets` for the `GET /pets`
    # method in the `PetStore` example.
    member operation_name : ::String, "operationName"

    # A key-value map defining required or optional method request
    # parameters that can be accepted by API Gateway. A key is a method
    # request parameter name matching the pattern of
    # `method.request.{location}.{name}`, where `location` is `querystring`,
    # `path`, or `header` and `name` is a valid and unique parameter name.
    # The value associated with the key is a Boolean flag indicating whether
    # the parameter is required (`true`) or optional (`false`). The method
    # request parameter names defined here are available in Integration to
    # be mapped to integration request parameters or templates.
    member request_parameters : ::Hash(::String, ::Bool), "requestParameters"

    # A key-value map specifying data schemas, represented by Model
    # resources, (as the mapped value) of the request payloads of given
    # content types (as the mapping key).
    member request_models : ::Hash(::String, ::String), "requestModels"

    # Gets a method response associated with a given HTTP status code.
    member method_responses : ::Hash(::String, AWS::APIGateway::MethodResponse), "methodResponses"

    # Gets the method's integration responsible for passing the
    # client-submitted request to the back end and performing necessary
    # transformations to make the request compliant with the back end.
    member method_integration : AWS::APIGateway::Integration, "methodIntegration"

    # A list of authorization scopes configured on the method. The scopes
    # are used with a `COGNITO_USER_POOLS` authorizer to authorize the
    # method invocation. The authorization works by matching the method
    # scopes against the scopes parsed from the access token in the incoming
    # request. The method invocation is authorized if any method scopes
    # matches a claimed scope in the access token. Otherwise, the invocation
    # is not authorized. When the method scope is configured, the client
    # must provide an access token instead of an identity token for
    # authorization purposes. The scopes are also used with a `JWT`
    # authorizer. When scopes are configured, the `scope` (or `scp`) claim
    # of the token must contain at least one of the configured scopes.
    member authorization_scopes : ::Array(::String), "authorizationScopes"

    define_shape_methods
  end

  # Represents a method response of a given HTTP status code returned to the
  # client. The method response is passed from the back end through the
  # associated integration response that can be transformed using a mapping
  # template.
  class MethodResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The method response's status code.
    member status_code : ::String, "statusCode"

    # A key-value map specifying required or optional response parameters
    # that API Gateway can send back to the caller. A key defines a method
    # response header and the value specifies whether the associated method
    # response header is required or not. The expression of the key must
    # match the pattern `method.response.header.{name}`, where `name` is a
    # valid and unique header name. API Gateway passes certain integration
    # response data to the method response headers specified here according
    # to the mapping you prescribe in the API's IntegrationResponse. The
    # integration response data that can be mapped include an integration
    # response header expressed in `integration.response.header.{name}`, a
    # static value enclosed within a pair of single quotes (e.g.,
    # `'application/json'`), or a JSON expression from the back-end response
    # payload in the form of `integration.response.body.{JSON-expression}`,
    # where `JSON-expression` is a valid JSON expression without the `$`
    # prefix.)
    member response_parameters : ::Hash(::String, ::Bool), "responseParameters"

    # Specifies the Model resources used for the response's content-type.
    # Response models are represented as a key/value map, with a
    # content-type as the key and a Model name as the value.
    member response_models : ::Hash(::String, ::String), "responseModels"

    define_shape_methods
  end

  # Specifies the method setting properties.
  class MethodSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether Amazon CloudWatch metrics are enabled for this
    # method.
    member metrics_enabled : ::Bool, "metricsEnabled", default: false

    # Specifies the logging level for this method, which affects the log
    # entries pushed to Amazon CloudWatch Logs. Valid values are `OFF`,
    # `ERROR`, and `INFO`. Choose `ERROR` to write only error-level entries
    # to CloudWatch Logs, or choose `INFO` to include all `ERROR` events as
    # well as extra informational events.
    member logging_level : ::String, "loggingLevel"

    # Specifies whether data trace logging is enabled for this method, which
    # affects the log entries pushed to Amazon CloudWatch Logs. This can be
    # useful to troubleshoot APIs, but can result in logging sensitive data.
    # We recommend that you don't enable this option for production APIs.
    member data_trace_enabled : ::Bool, "dataTraceEnabled", default: false

    # Specifies the throttling burst limit.
    member throttling_burst_limit : ::Int32, "throttlingBurstLimit", default: 0

    # Specifies the throttling rate limit.
    member throttling_rate_limit : ::Float64, "throttlingRateLimit", default: 0.0, converter: AWS::JSON::Float64Converter

    # Specifies whether responses should be cached and returned for
    # requests. A cache cluster must be enabled on the stage for responses
    # to be cached.
    member caching_enabled : ::Bool, "cachingEnabled", default: false

    # Specifies the time to live (TTL), in seconds, for cached responses.
    # The higher the TTL, the longer the response will be cached.
    member cache_ttl_in_seconds : ::Int32, "cacheTtlInSeconds", default: 0

    # Specifies whether the cached responses are encrypted.
    member cache_data_encrypted : ::Bool, "cacheDataEncrypted", default: false

    # Specifies whether authorization is required for a cache invalidation
    # request.
    member require_authorization_for_cache_control : ::Bool, "requireAuthorizationForCacheControl", default: false

    # Specifies how to handle unauthorized requests for cache invalidation.
    member unauthorized_cache_control_header_strategy : (AWS::APIGateway::UnauthorizedCacheControlHeaderStrategy | ::String), "unauthorizedCacheControlHeaderStrategy", converter: AWS::APIGateway::Converters::UnauthorizedCacheControlHeaderStrategy

    define_shape_methods
  end

  # Represents a summary of a Method resource, given a particular date and
  # time.
  class MethodSnapshot
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The method's authorization type. Valid values are `NONE` for open
    # access, `AWS_IAM` for using Amazon Web Services IAM permissions,
    # `CUSTOM` for using a custom authorizer, or `COGNITO_USER_POOLS` for
    # using a Cognito user pool.
    member authorization_type : ::String, "authorizationType"

    # Specifies whether the method requires a valid ApiKey.
    member api_key_required : ::Bool, "apiKeyRequired", default: false

    define_shape_methods
  end

  # Represents the data structure of a method's request or response payload.
  class Model
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the model resource.
    member id : ::String, "id"

    # The name of the model. Must be an alphanumeric string.
    member name : ::String, "name"

    # The description of the model.
    member description : ::String, "description"

    # The schema for the model. For `application/json` models, this should
    # be JSON schema draft 4 model. Do not include "\*/" characters in the
    # description of any properties because such "\*/" characters may be
    # interpreted as the closing marker for comments in some languages, such
    # as Java or JavaScript, causing the installation of your API's SDK
    # generated by API Gateway to fail.
    member schema : ::String, "schema"

    # The content-type for the model.
    member content_type : ::String, "contentType"

    define_shape_methods
  end

  # Represents a collection of Model resources.
  class Models
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current page of elements from this collection.
    member items : ::Array(AWS::APIGateway::Model), "item"

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    define_shape_methods
  end

  # The mutual TLS authentication configuration for a custom domain name. If
  # specified, API Gateway performs two-way authentication between the
  # client and the server. Clients must present a trusted certificate to
  # access your API.
  class MutualTlsAuthentication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An Amazon S3 URL that specifies the truststore for mutual TLS
    # authentication, for example `s3://bucket-name/key-name`. The
    # truststore can contain certificates from public or private certificate
    # authorities. To update the truststore, upload a new version to S3, and
    # then update your custom domain name to use the new version. To update
    # the truststore, you must have permissions to access the S3 object.
    member truststore_uri : ::String, "truststoreUri"

    # The version of the S3 object that contains your truststore. To specify
    # a version, you must have versioning enabled for the S3 bucket.
    member truststore_version : ::String, "truststoreVersion"

    # A list of warnings that API Gateway returns while processing your
    # truststore. Invalid certificates produce warnings. Mutual TLS is still
    # enabled, but some clients might not be able to access your API. To
    # resolve warnings, upload a new truststore to S3, and then update you
    # domain name to use the new version.
    member truststore_warnings : ::Array(::String), "truststoreWarnings"

    define_shape_methods
  end

  # The mutual TLS authentication configuration for a custom domain name. If
  # specified, API Gateway performs two-way authentication between the
  # client and the server. Clients must present a trusted certificate to
  # access your API.
  class MutualTlsAuthenticationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An Amazon S3 URL that specifies the truststore for mutual TLS
    # authentication, for example `s3://bucket-name/key-name`. The
    # truststore can contain certificates from public or private certificate
    # authorities. To update the truststore, upload a new version to S3, and
    # then update your custom domain name to use the new version. To update
    # the truststore, you must have permissions to access the S3 object.
    member truststore_uri : ::String, "truststoreUri"

    # The version of the S3 object that contains your truststore. To specify
    # a version, you must have versioning enabled for the S3 bucket
    member truststore_version : ::String, "truststoreVersion"

    define_shape_methods
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested resource is not found. Make sure that the request URI is
  # correct.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::APIGateway::Op, Op,
    {Add, "add", ""},
    {Remove, "remove", ""},
    {Replace, "replace", ""},
    {Move, "move", ""},
    {Copy, "copy", ""},
    {Test, "test", ""},
  )

  # For more information about supported patch operations, see [Patch
  # Operations](https://docs.aws.amazon.com/apigateway/latest/api/patch-operations.html).
  class PatchOperation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An update operation to be performed with this PATCH request. The valid
    # value can be add, remove, replace or copy. Not all valid operations
    # are supported for a given resource. Support of the operations depends
    # on specific operational contexts. Attempts to apply an unsupported
    # operation on a resource will return an error message..
    member op : (AWS::APIGateway::Op | ::String), "op", converter: AWS::APIGateway::Converters::Op

    # The op operation's target, as identified by a JSON Pointer value that
    # references a location within the targeted resource. For example, if
    # the target resource has an updateable property of {"name":"value"},
    # the path for this property is /name. If the name property value is a
    # JSON object (e.g., {"name": {"child/name": "child-value"}}), the path
    # for the child/name property will be /name/child~1name. Any slash ("/")
    # character appearing in path names must be escaped with "~1", as shown
    # in the example above. Each op operation can have only one path
    # associated with it.
    member path : ::String, "path"

    # The new target value of the update operation. It is applicable for the
    # add or replace operation. When using CLI to update a property of a
    # JSON value, enclose the JSON object with a pair of single quotes in a
    # Linux shell, e.g., '{"a": ...}'.
    member value : ::String, "value"

    # The copy update operation's source as identified by a JSON-Pointer
    # value referencing the location within the targeted resource to copy
    # the value from. For example, to promote a canary deployment, you copy
    # the canary deployment ID to the affiliated deployment ID by calling a
    # PATCH request on a Stage resource with "op":"copy",
    # "from":"/canarySettings/deploymentId" and "path":"/deploymentId".
    member from : ::String, "from"

    define_shape_methods
  end

  # Creates a customization of a GatewayResponse of a specified response
  # type and status code on the given RestApi.
  class PutGatewayResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The response type of the associated GatewayResponse
    member response_type : (AWS::APIGateway::GatewayResponseType | ::String), "responseType", converter: AWS::APIGateway::Converters::GatewayResponseType, ignore_serialize: true, required: true, http: {location: :label, wire: "responseType"}

    # The HTTP status code of the GatewayResponse.
    member status_code : ::String, "statusCode"

    # Response parameters (paths, query strings and headers) of the
    # GatewayResponse as a string-to-string map of key-value pairs.
    member response_parameters : ::Hash(::String, ::String), "responseParameters"

    # Response templates of the GatewayResponse as a string-to-string map of
    # key-value pairs.
    member response_templates : ::Hash(::String, ::String), "responseTemplates"

    define_shape_methods
  end

  # Sets up a method's integration.
  class PutIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # Specifies a put integration request's resource ID.
    member resource_id : ::String, "resourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceId"}

    # **Required.**
    # Specifies the HTTP method for the integration.
    member http_method : ::String, "requestHttpMethod", ignore_serialize: true, required: true, http: {location: :label, wire: "httpMethod"}

    # **Required.**
    # Specifies a put integration input's type.
    member type_ : (AWS::APIGateway::IntegrationType | ::String), "type", converter: AWS::APIGateway::Converters::IntegrationType, required: true

    # The HTTP method for the integration.
    member integration_http_method : ::String, "httpMethod"

    # Specifies Uniform Resource Identifier (URI) of the integration
    # endpoint. For HTTP or `HTTP_PROXY` integrations, the URI must be a
    # fully formed, encoded HTTP(S) URL according to the RFC-3986
    # specification, for either standard integration, where `connectionType`
    # is not `VPC_LINK`, or private integration, where `connectionType` is
    # `VPC_LINK`. For a private HTTP integration, the URI is not used for
    # routing. For `AWS` or `AWS_PROXY` integrations, the URI is of the form
    # `arn:aws:apigateway:{region}:{subdomain.service|service}:path|action/{service_api`}.
    # Here, {Region} is the API Gateway region (e.g., us-east-1); {service}
    # is the name of the integrated Amazon Web Services service (e.g., s3);
    # and {subdomain} is a designated subdomain supported by certain Amazon
    # Web Services service for fast host-name lookup. action can be used for
    # an Amazon Web Services service action-based API, using an
    # Action={name}&{p1}={v1}&p2={v2}... query string. The ensuing
    # {service_api} refers to a supported action {name} plus any required
    # input parameters. Alternatively, path can be used for an Amazon Web
    # Services service path-based API. The ensuing service_api refers to the
    # path to an Amazon Web Services service resource, including the region
    # of the integrated Amazon Web Services service, if applicable. For
    # example, for integration with the S3 API of `GetObject`, the `uri` can
    # be either
    # `arn:aws:apigateway:us-west-2:s3:action/GetObject&Bucket={bucket}&Key={key}`
    # or `arn:aws:apigateway:us-west-2:s3:path/{bucket}/{key}`.
    member uri : ::String, "uri"

    # The type of the network connection to the integration endpoint. The
    # valid value is `INTERNET` for connections through the public routable
    # internet or `VPC_LINK` for private connections between API Gateway and
    # a network load balancer in a VPC. The default value is `INTERNET`.
    member connection_type : (AWS::APIGateway::ConnectionType | ::String), "connectionType", converter: AWS::APIGateway::Converters::ConnectionType

    # The ID of the VpcLink used for the integration. Specify this value
    # only if you specify `VPC_LINK` as the connection type.
    member connection_id : ::String, "connectionId"

    # Specifies whether credentials are required for a put integration.
    member credentials : ::String, "credentials"

    # A key-value map specifying request parameters that are passed from the
    # method request to the back end. The key is an integration request
    # parameter name and the associated value is a method request parameter
    # value or static value that must be enclosed within single quotes and
    # pre-encoded as required by the back end. The method request parameter
    # value must match the pattern of `method.request.{location}.{name}`,
    # where `location` is `querystring`, `path`, or `header` and `name` must
    # be a valid and unique method request parameter name.
    member request_parameters : ::Hash(::String, ::String), "requestParameters"

    # Represents a map of Velocity templates that are applied on the request
    # payload based on the value of the Content-Type header sent by the
    # client. The content type value is the key in this map, and the
    # template (as a String) is the value.
    member request_templates : ::Hash(::String, ::String), "requestTemplates"

    # Specifies the pass-through behavior for incoming requests based on the
    # Content-Type header in the request, and the available mapping
    # templates specified as the `requestTemplates` property on the
    # Integration resource. There are three valid values: `WHEN_NO_MATCH`,
    # `WHEN_NO_TEMPLATES`, and `NEVER`.
    member passthrough_behavior : ::String, "passthroughBehavior"

    # Specifies a group of related cached parameters. By default, API
    # Gateway uses the resource ID as the `cacheNamespace`. You can specify
    # the same `cacheNamespace` across resources to return the same cached
    # data for requests to different resources.
    member cache_namespace : ::String, "cacheNamespace"

    # A list of request parameters whose values API Gateway caches. To be
    # valid values for `cacheKeyParameters`, these parameters must also be
    # specified for Method `requestParameters`.
    member cache_key_parameters : ::Array(::String), "cacheKeyParameters"

    # Specifies how to handle request payload content type conversions.
    # Supported values are `CONVERT_TO_BINARY` and `CONVERT_TO_TEXT`, with
    # the following behaviors:
    #
    # If this property is not defined, the request payload will be passed
    # through from the method request to integration request without
    # modification, provided that the `passthroughBehavior` is configured to
    # support payload pass-through.
    member content_handling : (AWS::APIGateway::ContentHandlingStrategy | ::String), "contentHandling", converter: AWS::APIGateway::Converters::ContentHandlingStrategy

    # Custom timeout between 50 and 29,000 milliseconds. The default value
    # is 29,000 milliseconds or 29 seconds. You can increase the default
    # value to longer than 29 seconds for Regional or private APIs only.
    member timeout_in_millis : ::Int32, "timeoutInMillis"

    member tls_config : AWS::APIGateway::TlsConfig, "tlsConfig"

    # The response transfer mode of the integration.
    member response_transfer_mode : (AWS::APIGateway::ResponseTransferMode | ::String), "responseTransferMode", converter: AWS::APIGateway::Converters::ResponseTransferMode

    # The ALB or NLB ARN to send the request to.
    member integration_target : ::String, "integrationTarget"

    define_shape_methods
  end

  # Represents a put integration response request.
  class PutIntegrationResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # Specifies a put integration response request's resource identifier.
    member resource_id : ::String, "resourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceId"}

    # **Required.**
    # Specifies a put integration response request's HTTP method.
    member http_method : ::String, "httpMethod", ignore_serialize: true, required: true, http: {location: :label, wire: "httpMethod"}

    # **Required.**
    # Specifies the status code that is used to map the integration response
    # to an existing MethodResponse.
    member status_code : ::String, "statusCode", ignore_serialize: true, required: true, http: {location: :label, wire: "statusCode"}

    # Specifies the selection pattern of a put integration response.
    member selection_pattern : ::String, "selectionPattern"

    # A key-value map specifying response parameters that are passed to the
    # method response from the back end. The key is a method response header
    # parameter name and the mapped value is an integration response header
    # value, a static value enclosed within a pair of single quotes, or a
    # JSON expression from the integration response body. The mapping key
    # must match the pattern of `method.response.header.{name}`, where
    # `name` is a valid and unique header name. The mapped non-static value
    # must match the pattern of `integration.response.header.{name}` or
    # `integration.response.body.{JSON-expression}`, where `name` must be a
    # valid and unique response header name and `JSON-expression` a valid
    # JSON expression without the `$` prefix.
    member response_parameters : ::Hash(::String, ::String), "responseParameters"

    # Specifies a put integration response's templates.
    member response_templates : ::Hash(::String, ::String), "responseTemplates"

    # Specifies how to handle response payload content type conversions.
    # Supported values are `CONVERT_TO_BINARY` and `CONVERT_TO_TEXT`, with
    # the following behaviors:
    #
    # If this property is not defined, the response payload will be passed
    # through from the integration response to the method response without
    # modification.
    member content_handling : (AWS::APIGateway::ContentHandlingStrategy | ::String), "contentHandling", converter: AWS::APIGateway::Converters::ContentHandlingStrategy

    define_shape_methods
  end

  # Request to add a method to an existing Resource resource.
  class PutMethodRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The Resource identifier for the new Method resource.
    member resource_id : ::String, "resourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceId"}

    # **Required.**
    # Specifies the method request's HTTP method type.
    member http_method : ::String, "httpMethod", ignore_serialize: true, required: true, http: {location: :label, wire: "httpMethod"}

    # **Required.**
    # The method's authorization type. Valid values are `NONE` for open
    # access, `AWS_IAM` for using Amazon Web Services IAM permissions,
    # `CUSTOM` for using a custom authorizer, `COGNITO_USER_POOLS` for using
    # a Cognito user pool, or `JWT` for using a JWT authorizer.
    member authorization_type : ::String, "authorizationType", required: true

    # Specifies the identifier of an Authorizer to use on this Method, if
    # the type is CUSTOM or COGNITO_USER_POOLS. The authorizer identifier is
    # generated by API Gateway when you created the authorizer.
    member authorizer_id : ::String, "authorizerId"

    # Specifies whether the method required a valid ApiKey.
    member api_key_required : ::Bool, "apiKeyRequired"

    # A human-friendly operation identifier for the method. For example, you
    # can assign the `operationName` of `ListPets` for the `GET /pets`
    # method in the `PetStore` example.
    member operation_name : ::String, "operationName"

    # A key-value map defining required or optional method request
    # parameters that can be accepted by API Gateway. A key defines a method
    # request parameter name matching the pattern of
    # `method.request.{location}.{name}`, where `location` is `querystring`,
    # `path`, or `header` and `name` is a valid and unique parameter name.
    # The value associated with the key is a Boolean flag indicating whether
    # the parameter is required (`true`) or optional (`false`). The method
    # request parameter names defined here are available in Integration to
    # be mapped to integration request parameters or body-mapping templates.
    member request_parameters : ::Hash(::String, ::Bool), "requestParameters"

    # Specifies the Model resources used for the request's content type.
    # Request models are represented as a key/value map, with a content type
    # as the key and a Model name as the value.
    member request_models : ::Hash(::String, ::String), "requestModels"

    # The identifier of a RequestValidator for validating the method
    # request.
    member request_validator_id : ::String, "requestValidatorId"

    # A list of authorization scopes configured on the method. The scopes
    # are used with a `COGNITO_USER_POOLS` authorizer to authorize the
    # method invocation. The authorization works by matching the method
    # scopes against the scopes parsed from the access token in the incoming
    # request. The method invocation is authorized if any method scopes
    # matches a claimed scope in the access token. Otherwise, the invocation
    # is not authorized. When the method scope is configured, the client
    # must provide an access token instead of an identity token for
    # authorization purposes. The scopes are also used with a `JWT`
    # authorizer. When scopes are configured, the `scope` (or `scp`) claim
    # of the token must contain at least one of the configured scopes.
    member authorization_scopes : ::Array(::String), "authorizationScopes"

    define_shape_methods
  end

  # Request to add a MethodResponse to an existing Method resource.
  class PutMethodResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The Resource identifier for the Method resource.
    member resource_id : ::String, "resourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceId"}

    # **Required.**
    # The HTTP verb of the Method resource.
    member http_method : ::String, "httpMethod", ignore_serialize: true, required: true, http: {location: :label, wire: "httpMethod"}

    # **Required.**
    # The method response's status code.
    member status_code : ::String, "statusCode", ignore_serialize: true, required: true, http: {location: :label, wire: "statusCode"}

    # A key-value map specifying required or optional response parameters
    # that API Gateway can send back to the caller. A key defines a method
    # response header name and the associated value is a Boolean flag
    # indicating whether the method response parameter is required or not.
    # The method response header names must match the pattern of
    # `method.response.header.{name}`, where `name` is a valid and unique
    # header name. The response parameter names defined here are available
    # in the integration response to be mapped from an integration response
    # header expressed in `integration.response.header.{name}`, a static
    # value enclosed within a pair of single quotes (e.g.,
    # `'application/json'`), or a JSON expression from the back-end response
    # payload in the form of `integration.response.body.{JSON-expression}`,
    # where `JSON-expression` is a valid JSON expression without the `$`
    # prefix.)
    member response_parameters : ::Hash(::String, ::Bool), "responseParameters"

    # Specifies the Model resources used for the response's content type.
    # Response models are represented as a key/value map, with a content
    # type as the key and a Model name as the value.
    member response_models : ::Hash(::String, ::String), "responseModels"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::APIGateway::PutMode, PutMode,
    {Merge, "merge", ""},
    {Overwrite, "overwrite", ""},
  )

  # A PUT request to update an existing API, with external API definitions
  # specified as the request body.
  class PutRestApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # The `mode` query parameter to specify the update mode. Valid values
    # are "merge" and "overwrite". By default, the update mode is "merge".
    member mode : (AWS::APIGateway::PutMode | ::String), "mode", converter: AWS::APIGateway::Converters::PutMode, ignore_serialize: true, http: {location: :query, wire: "mode"}

    # A query parameter to indicate whether to rollback the API update
    # (`true`) or not (`false`) when a warning is encountered. The default
    # value is `false`.
    member fail_on_warnings : ::Bool, "failOnWarnings", ignore_serialize: true, http: {location: :query, wire: "failonwarnings"}

    # Custom header parameters as part of the request. For example, to
    # exclude DocumentationParts from an imported API, set
    # `ignore=documentation` as a `parameters` value, as in the CLI command
    # of `aws apigateway import-rest-api --parameters ignore=documentation
    # --body 'file:///path/to/imported-api-body.json'`.
    member parameters : ::Hash(::String, ::String), "parameters", ignore_serialize: true, http: {location: :query_params}

    # **Required.**
    # The PUT request body containing external API definitions. Currently,
    # only OpenAPI definition JSON/YAML files are supported. The maximum
    # size of the API definition file is 6MB.
    member body : ::Bytes, "body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, required: true, http: {location: :payload, payload: :blob}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::APIGateway::QuotaPeriodType, QuotaPeriodType,
    {Day, "DAY", ""},
    {Week, "WEEK", ""},
    {Month, "MONTH", ""},
  )

  # Quotas configured for a usage plan.
  class QuotaSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The target maximum number of requests that can be made in a given time
    # period.
    member limit : ::Int32, "limit", default: 0

    # The number of requests subtracted from the given limit in the initial
    # time period.
    member offset : ::Int32, "offset", default: 0

    # The time period in which the limit applies. Valid values are "DAY",
    # "WEEK" or "MONTH".
    member period : (AWS::APIGateway::QuotaPeriodType | ::String), "period", converter: AWS::APIGateway::Converters::QuotaPeriodType

    define_shape_methods
  end

  class RejectDomainNameAccessAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the domain name access association resource.
    member domain_name_access_association_arn : ::String, "domainNameAccessAssociationArn", ignore_serialize: true, required: true, http: {location: :query, wire: "domainNameAccessAssociationArn"}

    # **Required.**
    # The ARN of the domain name.
    member domain_name_arn : ::String, "domainNameArn", ignore_serialize: true, required: true, http: {location: :query, wire: "domainNameArn"}

    define_shape_methods
  end

  # A set of validation rules for incoming Method requests.
  class RequestValidator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of this RequestValidator.
    member id : ::String, "id"

    # The name of this RequestValidator
    member name : ::String, "name"

    # A Boolean flag to indicate whether to validate a request body
    # according to the configured Model schema.
    member validate_request_body : ::Bool, "validateRequestBody", default: false

    # A Boolean flag to indicate whether to validate request parameters
    # (`true`) or not (`false`).
    member validate_request_parameters : ::Bool, "validateRequestParameters", default: false

    define_shape_methods
  end

  # A collection of RequestValidator resources of a given RestApi.
  class RequestValidators
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current page of elements from this collection.
    member items : ::Array(AWS::APIGateway::RequestValidator), "item"

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    define_shape_methods
  end

  # Represents an API resource.
  class Resource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource's identifier.
    member id : ::String, "id"

    # The parent resource's identifier.
    member parent_id : ::String, "parentId"

    # The last path segment for this resource.
    member path_part : ::String, "pathPart"

    # The full path for this resource.
    member path : ::String, "path"

    # Gets an API resource's method of a given HTTP verb.
    member resource_methods : ::Hash(::String, AWS::APIGateway::Method), "resourceMethods"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::APIGateway::ResourceOwner, ResourceOwner,
    {Self, "SELF", ""},
    {OtherAccounts, "OTHER_ACCOUNTS", ""},
  )

  # Represents a collection of Resource resources.
  class Resources
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current page of elements from this collection.
    member items : ::Array(AWS::APIGateway::Resource), "item"

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::APIGateway::ResponseTransferMode, ResponseTransferMode,
    {Buffered, "BUFFERED", ""},
    {Stream, "STREAM", ""},
  )

  # Represents a REST API.
  class RestApi
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The API's identifier. This identifier is unique across all of your
    # APIs in API Gateway.
    member id : ::String, "id"

    # The API's name.
    member name : ::String, "name"

    # The API's description.
    member description : ::String, "description"

    # The timestamp when the API was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    # A version identifier for the API.
    member version : ::String, "version"

    # The warning messages reported when `failonwarnings` is turned on
    # during API import.
    member warnings : ::Array(::String), "warnings"

    # The list of binary media types supported by the RestApi. By default,
    # the RestApi supports only UTF-8-encoded text payloads.
    member binary_media_types : ::Array(::String), "binaryMediaTypes"

    # A nullable integer that is used to enable compression (with
    # non-negative between 0 and 10485760 (10M) bytes, inclusive) or disable
    # compression (with a null value) on an API. When compression is
    # enabled, compression or decompression is not applied on the payload if
    # the payload size is smaller than this value. Setting it to zero allows
    # compression for any payload size.
    member minimum_compression_size : ::Int32, "minimumCompressionSize"

    # The source of the API key for metering requests according to a usage
    # plan. Valid values are: >`HEADER` to read the API key from the
    # `X-API-Key` header of a request. `AUTHORIZER` to read the API key from
    # the `UsageIdentifierKey` from a custom authorizer.
    member api_key_source : (AWS::APIGateway::ApiKeySourceType | ::String), "apiKeySource", converter: AWS::APIGateway::Converters::ApiKeySourceType

    # The endpoint configuration of this RestApi showing the endpoint types
    # and IP address types of the API.
    member endpoint_configuration : AWS::APIGateway::EndpointConfiguration, "endpointConfiguration"

    # A stringified JSON policy document that applies to this RestApi
    # regardless of the caller and Method configuration.
    member policy : ::String, "policy"

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    # Specifies whether clients can invoke your API by using the default
    # `execute-api` endpoint. By default, clients can invoke your API with
    # the default `https://{api_id}.execute-api.{region}.amazonaws.com`
    # endpoint. To require that clients use a custom domain name to invoke
    # your API, disable the default endpoint.
    member disable_execute_api_endpoint : ::Bool, "disableExecuteApiEndpoint", default: false

    # The API's root resource ID.
    member root_resource_id : ::String, "rootResourceId"

    # The Transport Layer Security (TLS) version + cipher suite for this
    # RestApi.
    member security_policy : (AWS::APIGateway::SecurityPolicy | ::String), "securityPolicy", converter: AWS::APIGateway::Converters::SecurityPolicy

    # The endpoint access mode of the RestApi.
    member endpoint_access_mode : (AWS::APIGateway::EndpointAccessMode | ::String), "endpointAccessMode", converter: AWS::APIGateway::Converters::EndpointAccessMode

    # The ApiStatus of the RestApi.
    member api_status : (AWS::APIGateway::ApiStatus | ::String), "apiStatus", converter: AWS::APIGateway::Converters::ApiStatus

    # The status message of the RestApi. When the status message is
    # `UPDATING` you can still invoke it.
    member api_status_message : ::String, "apiStatusMessage"

    define_shape_methods
  end

  # Contains references to your APIs and links that guide you in how to
  # interact with your collection. A collection offers a paginated view of
  # your APIs.
  class RestApis
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current page of elements from this collection.
    member items : ::Array(AWS::APIGateway::RestApi), "item"

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::APIGateway::RoutingMode, RoutingMode,
    {BasePathMappingOnly, "BASE_PATH_MAPPING_ONLY", ""},
    {RoutingRuleOnly, "ROUTING_RULE_ONLY", ""},
    {RoutingRuleThenBasePathMapping, "ROUTING_RULE_THEN_BASE_PATH_MAPPING", ""},
  )

  # A configuration property of an SDK type.
  class SdkConfigurationProperty
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of a an SdkType configuration property.
    member name : ::String, "name"

    # The user-friendly name of an SdkType configuration property.
    member friendly_name : ::String, "friendlyName"

    # The description of an SdkType configuration property.
    member description : ::String, "description"

    # A boolean flag of an SdkType configuration property to indicate if the
    # associated SDK configuration property is required (`true`) or not
    # (`false`).
    member required : ::Bool, "required", default: false

    # The default value of an SdkType configuration property.
    member default_value : ::String, "defaultValue"

    define_shape_methods
  end

  # The binary blob response to GetSdk, which contains the generated SDK.
  class SdkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The content-type header value in the HTTP response.
    member content_type : ::String, "contentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # The content-disposition header value in the HTTP response.
    member content_disposition : ::String, "contentDisposition", ignore_serialize: true, http: {location: :header, wire: "Content-Disposition"}

    # The binary blob response to GetSdk, which contains the generated SDK.
    member body : ::Bytes, "body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    define_shape_methods
  end

  # A type of SDK that API Gateway can generate.
  class SdkType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of an SdkType instance.
    member id : ::String, "id"

    # The user-friendly name of an SdkType instance.
    member friendly_name : ::String, "friendlyName"

    # The description of an SdkType.
    member description : ::String, "description"

    # A list of configuration properties of an SdkType.
    member configuration_properties : ::Array(AWS::APIGateway::SdkConfigurationProperty), "configurationProperties"

    define_shape_methods
  end

  # The collection of SdkType instances.
  class SdkTypes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current page of elements from this collection.
    member items : ::Array(AWS::APIGateway::SdkType), "item"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::APIGateway::SecurityPolicy, SecurityPolicy,
    {Tls10, "TLS_1_0", ""},
    {Tls12, "TLS_1_2", ""},
    {SecurityPolicyTls1313202509, "SecurityPolicy_TLS13_1_3_2025_09", ""},
    {SecurityPolicyTls1313Fips202509, "SecurityPolicy_TLS13_1_3_FIPS_2025_09", ""},
    {SecurityPolicyTls1312PfsPq202509, "SecurityPolicy_TLS13_1_2_PFS_PQ_2025_09", ""},
    {SecurityPolicyTls1312FipsPq202509, "SecurityPolicy_TLS13_1_2_FIPS_PQ_2025_09", ""},
    {SecurityPolicyTls1312FipsPfsPq202509, "SecurityPolicy_TLS13_1_2_FIPS_PFS_PQ_2025_09", ""},
    {SecurityPolicyTls1312Ext2Pq202509, "SecurityPolicy_TLS13_1_2_Ext2_PQ_2025_09", ""},
    {SecurityPolicyTls1312Ext2FipsPq202509, "SecurityPolicy_TLS13_1_2_Ext2_FIPS_PQ_2025_09", ""},
    {SecurityPolicyTls1312Pq202509, "SecurityPolicy_TLS13_1_2_PQ_2025_09", ""},
    {SecurityPolicyTls1312202106, "SecurityPolicy_TLS13_1_2_2021_06", ""},
    {SecurityPolicyTls132025Edge, "SecurityPolicy_TLS13_2025_EDGE", ""},
    {SecurityPolicyTls12Pfs2025Edge, "SecurityPolicy_TLS12_PFS_2025_EDGE", ""},
    {SecurityPolicyTls122018Edge, "SecurityPolicy_TLS12_2018_EDGE", ""},
  )

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member retry_after_seconds : ::String, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested service is not available. For details see the accompanying
  # error message. Retry after the specified time period.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message", http: true
  end

  # Represents a unique identifier for a version of a deployed RestApi that
  # is callable by users.
  class Stage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the Deployment that the stage points to.
    member deployment_id : ::String, "deploymentId"

    # The identifier of a client certificate for an API stage.
    member client_certificate_id : ::String, "clientCertificateId"

    # The name of the stage is the first path segment in the Uniform
    # Resource Identifier (URI) of a call to API Gateway. Stage names can
    # only contain alphanumeric characters, hyphens, and underscores.
    # Maximum length is 128 characters.
    member stage_name : ::String, "stageName"

    # The stage's description.
    member description : ::String, "description"

    # Specifies whether a cache cluster is enabled for the stage. To
    # activate a method-level cache, set `CachingEnabled` to `true` for a
    # method.
    member cache_cluster_enabled : ::Bool, "cacheClusterEnabled", default: false

    # The stage's cache capacity in GB. For more information about choosing
    # a cache size, see [Enabling API caching to enhance
    # responsiveness](https://docs.aws.amazon.com/apigateway/latest/developerguide/api-gateway-caching.html).
    member cache_cluster_size : (AWS::APIGateway::CacheClusterSize | ::String), "cacheClusterSize", converter: AWS::APIGateway::Converters::CacheClusterSize

    # The status of the cache cluster for the stage, if enabled.
    member cache_cluster_status : (AWS::APIGateway::CacheClusterStatus | ::String), "cacheClusterStatus", converter: AWS::APIGateway::Converters::CacheClusterStatus

    # A map that defines the method settings for a Stage resource. Keys
    # (designated as `/{method_setting_key` below) are method paths defined
    # as `{resource_path}/{http_method}` for an individual method override,
    # or `/\*/\*` for overriding all methods in the stage.
    member method_settings : ::Hash(::String, AWS::APIGateway::MethodSetting), "methodSettings"

    # A map that defines the stage variables for a Stage resource. Variable
    # names can have alphanumeric and underscore characters, and the values
    # must match `[A-Za-z0-9-._~:/?#&=,]+`.
    member variables : ::Hash(::String, ::String), "variables"

    # The version of the associated API documentation.
    member documentation_version : ::String, "documentationVersion"

    # Settings for logging access in this stage.
    member access_log_settings : AWS::APIGateway::AccessLogSettings, "accessLogSettings"

    # Settings for the canary deployment in this stage.
    member canary_settings : AWS::APIGateway::CanarySettings, "canarySettings"

    # Specifies whether active tracing with X-ray is enabled for the Stage.
    member tracing_enabled : ::Bool, "tracingEnabled", default: false

    # The ARN of the WebAcl associated with the Stage.
    member web_acl_arn : ::String, "webAclArn"

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The timestamp when the stage was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the stage last updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A reference to a unique stage identified in the format
  # `{restApiId}/{stage}`.
  class StageKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId"

    # The stage name associated with the stage key.
    member stage_name : ::String, "stageName"

    define_shape_methods
  end

  # A list of Stage resources that are associated with the ApiKey resource.
  class Stages
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current page of elements from this collection.
    member item : ::Array(AWS::APIGateway::Stage), "item"

    define_shape_methods
  end

  # Adds or updates a tag on a given resource.
  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of a resource that can be tagged.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The key-value map of strings. The valid character set is
    # [a-zA-Z+-=._:/]. The tag key can be up to 128 characters and must not
    # start with `aws:`. The tag value can be up to 256 characters.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  # The collection of tags. Each tag element is associated with a given
  # resource.
  class Tags
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Represents a mapping template used to transform a payload.
  class Template
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Apache Velocity Template Language (VTL) template content used for
    # the template resource.
    member value : ::String, "value"

    define_shape_methods
  end

  # Make a request to simulate the invocation of an Authorizer.
  class TestInvokeAuthorizerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # Specifies a test invoke authorizer request's Authorizer ID.
    member authorizer_id : ::String, "authorizerId", ignore_serialize: true, required: true, http: {location: :label, wire: "authorizerId"}

    # A key-value map of headers to simulate an incoming invocation request.
    # This is where the incoming authorization token, or identity source,
    # should be specified.
    member headers : ::Hash(::String, ::String), "headers"

    # The headers as a map from string to list of values to simulate an
    # incoming invocation request. This is where the incoming authorization
    # token, or identity source, may be specified.
    member multi_value_headers : ::Hash(::String, ::Array(::String)), "multiValueHeaders"

    # The URI path, including query string, of the simulated invocation
    # request. Use this to specify path parameters and query string
    # parameters.
    member path_with_query_string : ::String, "pathWithQueryString"

    # The simulated request body of an incoming invocation request.
    member body : ::String, "body"

    # A key-value map of stage variables to simulate an invocation on a
    # deployed Stage.
    member stage_variables : ::Hash(::String, ::String), "stageVariables"

    # A key-value map of additional context variables.
    member additional_context : ::Hash(::String, ::String), "additionalContext"

    define_shape_methods
  end

  # Represents the response of the test invoke request for a custom
  # Authorizer
  class TestInvokeAuthorizerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The HTTP status code that the client would have received. Value is 0
    # if the authorizer succeeded.
    member client_status : ::Int32, "clientStatus", default: 0

    # The API Gateway execution log for the test authorizer request.
    member log : ::String, "log"

    # The execution latency, in ms, of the test authorizer request.
    member latency : ::Int64, "latency", default: 0_i64

    # The principal identity returned by the Authorizer
    member principal_id : ::String, "principalId"

    # The JSON policy document returned by the Authorizer
    member policy : ::String, "policy"

    # The authorization response.
    member authorization : ::Hash(::String, ::Array(::String)), "authorization"

    # The open identity claims, with any supported custom attributes,
    # returned from the Cognito Your User Pool configured for the API.
    member claims : ::Hash(::String, ::String), "claims"

    define_shape_methods
  end

  # Make a request to simulate the invocation of a Method.
  class TestInvokeMethodRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # Specifies a test invoke method request's resource ID.
    member resource_id : ::String, "resourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceId"}

    # **Required.**
    # Specifies a test invoke method request's HTTP method.
    member http_method : ::String, "httpMethod", ignore_serialize: true, required: true, http: {location: :label, wire: "httpMethod"}

    # The URI path, including query string, of the simulated invocation
    # request. Use this to specify path parameters and query string
    # parameters.
    member path_with_query_string : ::String, "pathWithQueryString"

    # The simulated request body of an incoming invocation request.
    member body : ::String, "body"

    # A key-value map of headers to simulate an incoming invocation request.
    member headers : ::Hash(::String, ::String), "headers"

    # The headers as a map from string to list of values to simulate an
    # incoming invocation request.
    member multi_value_headers : ::Hash(::String, ::Array(::String)), "multiValueHeaders"

    # A ClientCertificate identifier to use in the test invocation. API
    # Gateway will use the certificate when making the HTTPS request to the
    # defined back-end endpoint.
    member client_certificate_id : ::String, "clientCertificateId"

    # A key-value map of stage variables to simulate an invocation on a
    # deployed Stage.
    member stage_variables : ::Hash(::String, ::String), "stageVariables"

    define_shape_methods
  end

  # Represents the response of the test invoke request in the HTTP method.
  class TestInvokeMethodResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The HTTP status code.
    member status : ::Int32, "status", default: 0

    # The body of the HTTP response.
    member body : ::String, "body"

    # The headers of the HTTP response.
    member headers : ::Hash(::String, ::String), "headers"

    # The headers of the HTTP response as a map from string to list of
    # values.
    member multi_value_headers : ::Hash(::String, ::Array(::String)), "multiValueHeaders"

    # The API Gateway execution log for the test invoke request.
    member log : ::String, "log"

    # The execution latency, in ms, of the test invoke request.
    member latency : ::Int64, "latency", default: 0_i64

    define_shape_methods
  end

  # The API request rate limits.
  class ThrottleSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The API target request burst rate limit. This allows more requests
    # through for a period of time than the target rate limit.
    member burst_limit : ::Int32, "burstLimit", default: 0

    # The API target request rate limit.
    member rate_limit : ::Float64, "rateLimit", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Specifies the TLS configuration for an integration.
  class TlsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether or not API Gateway skips verification that the
    # certificate for an integration endpoint is issued by a supported
    # certificate authority. This isn’t recommended, but it enables you to
    # use certificates that are signed by private certificate authorities,
    # or certificates that are self-signed. If enabled, API Gateway still
    # performs basic certificate validation, which includes checking the
    # certificate's expiration date, hostname, and presence of a root
    # certificate authority. Supported only for `HTTP` and `HTTP_PROXY`
    # integrations.
    #
    # **Important:**
    #
    # Enabling `insecureSkipVerification` isn't recommended, especially for
    # integrations with public HTTPS endpoints. If you enable
    # `insecureSkipVerification`, you increase the risk of man-in-the-middle
    # attacks.
    member insecure_skip_verification : ::Bool, "insecureSkipVerification", default: false

    define_shape_methods
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member retry_after_seconds : ::String, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    member message : ::String, "message"

    define_shape_methods
  end

  # The request has reached its throttling limit. Retry after the specified
  # time period.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message", http: true
  end

  ::AWS::Core.define_aws_enum(::AWS::APIGateway::UnauthorizedCacheControlHeaderStrategy, UnauthorizedCacheControlHeaderStrategy,
    {FailWith403, "FAIL_WITH_403", ""},
    {SucceedWithResponseHeader, "SUCCEED_WITH_RESPONSE_HEADER", ""},
    {SucceedWithoutResponseHeader, "SUCCEED_WITHOUT_RESPONSE_HEADER", ""},
  )

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request is denied because the caller has insufficient permissions.
  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "message"
  end

  # Removes a tag from a given resource.
  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of a resource that can be tagged.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The Tag keys to delete.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  # Requests API Gateway to change information about the current Account
  # resource.
  class UpdateAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # For more information about supported patch operations, see [Patch
    # Operations](https://docs.aws.amazon.com/apigateway/latest/api/patch-operations.html).
    member patch_operations : ::Array(AWS::APIGateway::PatchOperation), "patchOperations"

    define_shape_methods
  end

  # A request to change information about an ApiKey resource.
  class UpdateApiKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the ApiKey resource to be updated.
    member api_key : ::String, "apiKey", ignore_serialize: true, required: true, http: {location: :label, wire: "apiKey"}

    # For more information about supported patch operations, see [Patch
    # Operations](https://docs.aws.amazon.com/apigateway/latest/api/patch-operations.html).
    member patch_operations : ::Array(AWS::APIGateway::PatchOperation), "patchOperations"

    define_shape_methods
  end

  # Request to update an existing Authorizer resource.
  class UpdateAuthorizerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The identifier of the Authorizer resource.
    member authorizer_id : ::String, "authorizerId", ignore_serialize: true, required: true, http: {location: :label, wire: "authorizerId"}

    # For more information about supported patch operations, see [Patch
    # Operations](https://docs.aws.amazon.com/apigateway/latest/api/patch-operations.html).
    member patch_operations : ::Array(AWS::APIGateway::PatchOperation), "patchOperations"

    define_shape_methods
  end

  # A request to change information about the BasePathMapping resource.
  class UpdateBasePathMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain name of the BasePathMapping resource to change.
    member domain_name : ::String, "domainName", ignore_serialize: true, required: true, http: {location: :label, wire: "domainName"}

    # The identifier for the domain name resource. Supported only for
    # private custom domain names.
    member domain_name_id : ::String, "domainNameId", ignore_serialize: true, http: {location: :query, wire: "domainNameId"}

    # **Required.**
    # The base path of the BasePathMapping resource to change.
    #
    # To specify an empty base path, set this parameter to `'(none)'`.
    member base_path : ::String, "basePath", ignore_serialize: true, required: true, http: {location: :label, wire: "basePath"}

    # For more information about supported patch operations, see [Patch
    # Operations](https://docs.aws.amazon.com/apigateway/latest/api/patch-operations.html).
    member patch_operations : ::Array(AWS::APIGateway::PatchOperation), "patchOperations"

    define_shape_methods
  end

  # A request to change information about an ClientCertificate resource.
  class UpdateClientCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the ClientCertificate resource to be updated.
    member client_certificate_id : ::String, "clientCertificateId", ignore_serialize: true, required: true, http: {location: :label, wire: "clientCertificateId"}

    # For more information about supported patch operations, see [Patch
    # Operations](https://docs.aws.amazon.com/apigateway/latest/api/patch-operations.html).
    member patch_operations : ::Array(AWS::APIGateway::PatchOperation), "patchOperations"

    define_shape_methods
  end

  # Requests API Gateway to change information about a Deployment resource.
  class UpdateDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The replacement identifier for the Deployment resource to change
    # information about.
    member deployment_id : ::String, "deploymentId", ignore_serialize: true, required: true, http: {location: :label, wire: "deploymentId"}

    # For more information about supported patch operations, see [Patch
    # Operations](https://docs.aws.amazon.com/apigateway/latest/api/patch-operations.html).
    member patch_operations : ::Array(AWS::APIGateway::PatchOperation), "patchOperations"

    define_shape_methods
  end

  # Updates an existing documentation part of a given API.
  class UpdateDocumentationPartRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The identifier of the to-be-updated documentation part.
    member documentation_part_id : ::String, "documentationPartId", ignore_serialize: true, required: true, http: {location: :label, wire: "documentationPartId"}

    # For more information about supported patch operations, see [Patch
    # Operations](https://docs.aws.amazon.com/apigateway/latest/api/patch-operations.html).
    member patch_operations : ::Array(AWS::APIGateway::PatchOperation), "patchOperations"

    define_shape_methods
  end

  # Updates an existing documentation version of an API.
  class UpdateDocumentationVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The version identifier of the to-be-updated documentation version.
    member documentation_version : ::String, "documentationVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "documentationVersion"}

    # For more information about supported patch operations, see [Patch
    # Operations](https://docs.aws.amazon.com/apigateway/latest/api/patch-operations.html).
    member patch_operations : ::Array(AWS::APIGateway::PatchOperation), "patchOperations"

    define_shape_methods
  end

  # A request to change information about the DomainName resource.
  class UpdateDomainNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the DomainName resource to be changed.
    member domain_name : ::String, "domainName", ignore_serialize: true, required: true, http: {location: :label, wire: "domainName"}

    # The identifier for the domain name resource. Supported only for
    # private custom domain names.
    member domain_name_id : ::String, "domainNameId", ignore_serialize: true, http: {location: :query, wire: "domainNameId"}

    # For more information about supported patch operations, see [Patch
    # Operations](https://docs.aws.amazon.com/apigateway/latest/api/patch-operations.html).
    member patch_operations : ::Array(AWS::APIGateway::PatchOperation), "patchOperations"

    define_shape_methods
  end

  # Updates a GatewayResponse of a specified response type on the given
  # RestApi.
  class UpdateGatewayResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The response type of the associated GatewayResponse.
    member response_type : (AWS::APIGateway::GatewayResponseType | ::String), "responseType", converter: AWS::APIGateway::Converters::GatewayResponseType, ignore_serialize: true, required: true, http: {location: :label, wire: "responseType"}

    # For more information about supported patch operations, see [Patch
    # Operations](https://docs.aws.amazon.com/apigateway/latest/api/patch-operations.html).
    member patch_operations : ::Array(AWS::APIGateway::PatchOperation), "patchOperations"

    define_shape_methods
  end

  # Represents an update integration request.
  class UpdateIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # Represents an update integration request's resource identifier.
    member resource_id : ::String, "resourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceId"}

    # **Required.**
    # Represents an update integration request's HTTP method.
    member http_method : ::String, "httpMethod", ignore_serialize: true, required: true, http: {location: :label, wire: "httpMethod"}

    # For more information about supported patch operations, see [Patch
    # Operations](https://docs.aws.amazon.com/apigateway/latest/api/patch-operations.html).
    member patch_operations : ::Array(AWS::APIGateway::PatchOperation), "patchOperations"

    define_shape_methods
  end

  # Represents an update integration response request.
  class UpdateIntegrationResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # Specifies an update integration response request's resource
    # identifier.
    member resource_id : ::String, "resourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceId"}

    # **Required.**
    # Specifies an update integration response request's HTTP method.
    member http_method : ::String, "httpMethod", ignore_serialize: true, required: true, http: {location: :label, wire: "httpMethod"}

    # **Required.**
    # Specifies an update integration response request's status code.
    member status_code : ::String, "statusCode", ignore_serialize: true, required: true, http: {location: :label, wire: "statusCode"}

    # For more information about supported patch operations, see [Patch
    # Operations](https://docs.aws.amazon.com/apigateway/latest/api/patch-operations.html).
    member patch_operations : ::Array(AWS::APIGateway::PatchOperation), "patchOperations"

    define_shape_methods
  end

  # Request to update an existing Method resource.
  class UpdateMethodRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The Resource identifier for the Method resource.
    member resource_id : ::String, "resourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceId"}

    # **Required.**
    # The HTTP verb of the Method resource.
    member http_method : ::String, "httpMethod", ignore_serialize: true, required: true, http: {location: :label, wire: "httpMethod"}

    # For more information about supported patch operations, see [Patch
    # Operations](https://docs.aws.amazon.com/apigateway/latest/api/patch-operations.html).
    member patch_operations : ::Array(AWS::APIGateway::PatchOperation), "patchOperations"

    define_shape_methods
  end

  # A request to update an existing MethodResponse resource.
  class UpdateMethodResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The Resource identifier for the MethodResponse resource.
    member resource_id : ::String, "resourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceId"}

    # **Required.**
    # The HTTP verb of the Method resource.
    member http_method : ::String, "httpMethod", ignore_serialize: true, required: true, http: {location: :label, wire: "httpMethod"}

    # **Required.**
    # The status code for the MethodResponse resource.
    member status_code : ::String, "statusCode", ignore_serialize: true, required: true, http: {location: :label, wire: "statusCode"}

    # For more information about supported patch operations, see [Patch
    # Operations](https://docs.aws.amazon.com/apigateway/latest/api/patch-operations.html).
    member patch_operations : ::Array(AWS::APIGateway::PatchOperation), "patchOperations"

    define_shape_methods
  end

  # Request to update an existing model in an existing RestApi resource.
  class UpdateModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The name of the model to update.
    member model_name : ::String, "modelName", ignore_serialize: true, required: true, http: {location: :label, wire: "modelName"}

    # For more information about supported patch operations, see [Patch
    # Operations](https://docs.aws.amazon.com/apigateway/latest/api/patch-operations.html).
    member patch_operations : ::Array(AWS::APIGateway::PatchOperation), "patchOperations"

    define_shape_methods
  end

  # Updates a RequestValidator of a given RestApi.
  class UpdateRequestValidatorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The identifier of RequestValidator to be updated.
    member request_validator_id : ::String, "requestValidatorId", ignore_serialize: true, required: true, http: {location: :label, wire: "requestValidatorId"}

    # For more information about supported patch operations, see [Patch
    # Operations](https://docs.aws.amazon.com/apigateway/latest/api/patch-operations.html).
    member patch_operations : ::Array(AWS::APIGateway::PatchOperation), "patchOperations"

    define_shape_methods
  end

  # Request to change information about a Resource resource.
  class UpdateResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The identifier of the Resource resource.
    member resource_id : ::String, "resourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceId"}

    # For more information about supported patch operations, see [Patch
    # Operations](https://docs.aws.amazon.com/apigateway/latest/api/patch-operations.html).
    member patch_operations : ::Array(AWS::APIGateway::PatchOperation), "patchOperations"

    define_shape_methods
  end

  # Request to update an existing RestApi resource in your collection.
  class UpdateRestApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # For more information about supported patch operations, see [Patch
    # Operations](https://docs.aws.amazon.com/apigateway/latest/api/patch-operations.html).
    member patch_operations : ::Array(AWS::APIGateway::PatchOperation), "patchOperations"

    define_shape_methods
  end

  # Requests API Gateway to change information about a Stage resource.
  class UpdateStageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string identifier of the associated RestApi.
    member rest_api_id : ::String, "restApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "restApiId"}

    # **Required.**
    # The name of the Stage resource to change information about.
    member stage_name : ::String, "stageName", ignore_serialize: true, required: true, http: {location: :label, wire: "stageName"}

    # For more information about supported patch operations, see [Patch
    # Operations](https://docs.aws.amazon.com/apigateway/latest/api/patch-operations.html).
    member patch_operations : ::Array(AWS::APIGateway::PatchOperation), "patchOperations"

    define_shape_methods
  end

  # The PATCH request to update a usage plan of a given plan Id.
  class UpdateUsagePlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Id of the to-be-updated usage plan.
    member usage_plan_id : ::String, "usagePlanId", ignore_serialize: true, required: true, http: {location: :label, wire: "usagePlanId"}

    # For more information about supported patch operations, see [Patch
    # Operations](https://docs.aws.amazon.com/apigateway/latest/api/patch-operations.html).
    member patch_operations : ::Array(AWS::APIGateway::PatchOperation), "patchOperations"

    define_shape_methods
  end

  # The PATCH request to grant a temporary extension to the remaining quota
  # of a usage plan associated with a specified API key.
  class UpdateUsageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Id of the usage plan associated with the usage data.
    member usage_plan_id : ::String, "usagePlanId", ignore_serialize: true, required: true, http: {location: :label, wire: "usagePlanId"}

    # **Required.**
    # The identifier of the API key associated with the usage plan in which
    # a temporary extension is granted to the remaining quota.
    member key_id : ::String, "keyId", ignore_serialize: true, required: true, http: {location: :label, wire: "keyId"}

    # For more information about supported patch operations, see [Patch
    # Operations](https://docs.aws.amazon.com/apigateway/latest/api/patch-operations.html).
    member patch_operations : ::Array(AWS::APIGateway::PatchOperation), "patchOperations"

    define_shape_methods
  end

  # Updates an existing VpcLink of a specified identifier.
  class UpdateVpcLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the VpcLink. It is used in an Integration to
    # reference this VpcLink.
    member vpc_link_id : ::String, "vpcLinkId", ignore_serialize: true, required: true, http: {location: :label, wire: "vpcLinkId"}

    # For more information about supported patch operations, see [Patch
    # Operations](https://docs.aws.amazon.com/apigateway/latest/api/patch-operations.html).
    member patch_operations : ::Array(AWS::APIGateway::PatchOperation), "patchOperations"

    define_shape_methods
  end

  # Represents the usage data of a usage plan.
  class Usage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The plan Id associated with this usage data.
    member usage_plan_id : ::String, "usagePlanId"

    # The starting date of the usage data.
    member start_date : ::String, "startDate"

    # The ending date of the usage data.
    member end_date : ::String, "endDate"

    # The usage data, as daily logs of used and remaining quotas, over the
    # specified time interval indexed over the API keys in a usage plan. For
    # example, `{..., "values" : { "{api_key}" : [ [0, 100], [10, 90], [100,
    # 10]]}`, where `{api_key}` stands for an API key value and the daily
    # log entry is of the format `[used quota, remaining quota]`.
    member items : ::Hash(::String, ::Array(::Array(::Int64))), "values"

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    define_shape_methods
  end

  # Represents a usage plan used to specify who can assess associated API
  # stages. Optionally, target request rate and quota limits can be set. In
  # some cases clients can exceed the targets that you set. Don’t rely on
  # usage plans to control costs. Consider using [Amazon Web Services
  # Budgets](https://docs.aws.amazon.com/cost-management/latest/userguide/budgets-managing-costs.html)
  # to monitor costs and
  # [WAF](https://docs.aws.amazon.com/waf/latest/developerguide/waf-chapter.html)
  # to manage API requests.
  class UsagePlan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of a UsagePlan resource.
    member id : ::String, "id"

    # The name of a usage plan.
    member name : ::String, "name"

    # The description of a usage plan.
    member description : ::String, "description"

    # The associated API stages of a usage plan.
    member api_stages : ::Array(AWS::APIGateway::ApiStage), "apiStages"

    # A map containing method level throttling information for API stage in
    # a usage plan.
    member throttle : AWS::APIGateway::ThrottleSettings, "throttle"

    # The target maximum number of permitted requests per a given unit time
    # interval.
    member quota : AWS::APIGateway::QuotaSettings, "quota"

    # The Amazon Web Services Marketplace product identifier to associate
    # with the usage plan as a SaaS product on the Amazon Web Services
    # Marketplace.
    member product_code : ::String, "productCode"

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Represents a usage plan key to identify a plan customer.
  class UsagePlanKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Id of a usage plan key.
    member id : ::String, "id"

    # The type of a usage plan key. Currently, the valid key type is
    # `API_KEY`.
    member type_ : ::String, "type"

    # The value of a usage plan key.
    member value : ::String, "value"

    # The name of a usage plan key.
    member name : ::String, "name"

    define_shape_methods
  end

  # Represents the collection of usage plan keys added to usage plans for
  # the associated API keys and, possibly, other types of keys.
  class UsagePlanKeys
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current page of elements from this collection.
    member items : ::Array(AWS::APIGateway::UsagePlanKey), "item"

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    define_shape_methods
  end

  # Represents a collection of usage plans for an Amazon Web Services
  # account.
  class UsagePlans
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current page of elements from this collection.
    member items : ::Array(AWS::APIGateway::UsagePlan), "item"

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    define_shape_methods
  end

  # An API Gateway VPC link for a RestApi to access resources in an Amazon
  # Virtual Private Cloud (VPC).
  class VpcLink
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the VpcLink. It is used in an Integration to
    # reference this VpcLink.
    member id : ::String, "id"

    # The name used to label and identify the VPC link.
    member name : ::String, "name"

    # The description of the VPC link.
    member description : ::String, "description"

    # The ARN of the network load balancer of the VPC targeted by the VPC
    # link. The network load balancer must be owned by the same Amazon Web
    # Services account of the API owner.
    member target_arns : ::Array(::String), "targetArns"

    # The status of the VPC link. The valid values are `AVAILABLE`,
    # `PENDING`, `DELETING`, or `FAILED`. Deploying an API will wait if the
    # status is `PENDING` and will fail if the status is `DELETING`.
    member status : (AWS::APIGateway::VpcLinkStatus | ::String), "status", converter: AWS::APIGateway::Converters::VpcLinkStatus

    # A description about the VPC link status.
    member status_message : ::String, "statusMessage"

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::APIGateway::VpcLinkStatus, VpcLinkStatus,
    {Available, "AVAILABLE", ""},
    {Pending, "PENDING", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  # The collection of VPC links under the caller's account in a region.
  class VpcLinks
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current page of elements from this collection.
    member items : ::Array(AWS::APIGateway::VpcLink), "item"

    # The current pagination position in the paged result set.
    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    define_shape_methods
  end
end
