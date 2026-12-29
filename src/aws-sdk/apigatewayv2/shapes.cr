require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ApiGatewayV2
  # Represents a domain name and certificate for a portal.
  class ACMManaged
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The certificate ARN.
    member certificate_arn : ::String, "certificateArn", required: true

    # **Required.**
    # The domain name.
    member domain_name : ::String, "domainName", required: true

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Settings for logging access in a stage.
  class AccessLogSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the CloudWatch Logs log group to receive access logs.
    member destination_arn : ::String, "destinationArn"

    # A single line format of the access logs of data, as specified by
    # selected $context variables. The format must include at least
    # $context.requestId.
    member format : ::String, "format"

    define_shape_methods
  end

  # Represents an API.
  class Api
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URI of the API, of the form
    # {api-id}.execute-api.{region}.amazonaws.com. The stage name is
    # typically appended to this URI to form a complete path to a deployed
    # API stage.
    member api_endpoint : ::String, "apiEndpoint"

    # Specifies whether an API is managed by API Gateway. You can't update
    # or delete a managed API by using API Gateway. A managed API can be
    # deleted only through the tooling or service that created it.
    member api_gateway_managed : ::Bool, "apiGatewayManaged"

    # The API ID.
    member api_id : ::String, "apiId"

    # An API key selection expression. Supported only for WebSocket APIs.
    # See [API Key Selection
    # Expressions](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-api-selection-expressions.html#apigateway-websocket-api-apikey-selection-expressions).
    member api_key_selection_expression : ::String, "apiKeySelectionExpression"

    # A CORS configuration. Supported only for HTTP APIs.
    member cors_configuration : AWS::ApiGatewayV2::Cors, "corsConfiguration"

    # The timestamp when the API was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter

    # The description of the API.
    member description : ::String, "description"

    # Avoid validating models when creating a deployment. Supported only for
    # WebSocket APIs.
    member disable_schema_validation : ::Bool, "disableSchemaValidation"

    # Specifies whether clients can invoke your API by using the default
    # execute-api endpoint. By default, clients can invoke your API with the
    # default https://{api_id}.execute-api.{region}.amazonaws.com endpoint.
    # To require that clients use a custom domain name to invoke your API,
    # disable the default endpoint.
    member disable_execute_api_endpoint : ::Bool, "disableExecuteApiEndpoint"

    # The validation information during API import. This may include
    # particular properties of your OpenAPI definition which are ignored
    # during import. Supported only for HTTP APIs.
    member import_info : ::Array(::String), "importInfo"

    # The IP address types that can invoke the API.
    member ip_address_type : (AWS::ApiGatewayV2::IpAddressType | ::String), "ipAddressType", converter: AWS::ApiGatewayV2::Converters::IpAddressType

    # **Required.**
    # The name of the API.
    member name : ::String, "name", required: true

    # **Required.**
    # The API protocol.
    member protocol_type : (AWS::ApiGatewayV2::ProtocolType | ::String), "protocolType", converter: AWS::ApiGatewayV2::Converters::ProtocolType, required: true

    # **Required.**
    # The route selection expression for the API. For HTTP APIs, the
    # routeSelectionExpression must be ${request.method} ${request.path}. If
    # not provided, this will be the default for HTTP APIs. This property is
    # required for WebSocket APIs.
    member route_selection_expression : ::String, "routeSelectionExpression", required: true

    # A collection of tags associated with the API.
    member tags : ::Hash(::String, ::String), "tags"

    # A version identifier for the API.
    member version : ::String, "version"

    # The warning messages reported when failonwarnings is turned on during
    # API import.
    member warnings : ::Array(::String), "warnings"

    define_shape_methods
  end

  # Represents an API mapping.
  class ApiMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The API identifier.
    member api_id : ::String, "apiId", required: true

    # The API mapping identifier.
    member api_mapping_id : ::String, "apiMappingId"

    # The API mapping key.
    member api_mapping_key : ::String, "apiMappingKey"

    # **Required.**
    # The API stage.
    member stage : ::String, "stage", required: true

    define_shape_methods
  end

  # Represents an authorization configuration for a portal.
  class Authorization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Cognito configuration.
    member cognito_config : AWS::ApiGatewayV2::CognitoConfig, "cognitoConfig"

    # Provide no authorization for your portal. This makes your portal
    # publicly accesible on the web.
    member none : AWS::ApiGatewayV2::None, "none"

    define_shape_methods
  end

  # The authorization type. For WebSocket APIs, valid values are NONE for
  # open access, AWS_IAM for using AWS IAM permissions, and CUSTOM for using
  # a Lambda authorizer. For HTTP APIs, valid values are NONE for open
  # access, JWT for using JSON Web Tokens, AWS_IAM for using AWS IAM
  # permissions, and CUSTOM for using a Lambda authorizer.
  ::AWS::Core.define_aws_enum(::AWS::ApiGatewayV2::AuthorizationType, AuthorizationType,
    {None, "NONE", ""},
    {AwsIam, "AWS_IAM", ""},
    {Custom, "CUSTOM", ""},
    {Jwt, "JWT", ""},
  )

  # Represents an authorizer.
  class Authorizer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the required credentials as an IAM role for API Gateway to
    # invoke the authorizer. To specify an IAM role for API Gateway to
    # assume, use the role's Amazon Resource Name (ARN). To use
    # resource-based permissions on the Lambda function, don't specify this
    # parameter. Supported only for REQUEST authorizers.
    member authorizer_credentials_arn : ::String, "authorizerCredentialsArn"

    # The authorizer identifier.
    member authorizer_id : ::String, "authorizerId"

    # Specifies the format of the payload sent to an HTTP API Lambda
    # authorizer. Required for HTTP API Lambda authorizers. Supported values
    # are 1.0 and 2.0. To learn more, see [Working with AWS Lambda
    # authorizers for HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-lambda-authorizer.html).
    member authorizer_payload_format_version : ::String, "authorizerPayloadFormatVersion"

    # The time to live (TTL) for cached authorizer results, in seconds. If
    # it equals 0, authorization caching is disabled. If it is greater than
    # 0, API Gateway caches authorizer responses. The maximum value is 3600,
    # or 1 hour. Supported only for HTTP API Lambda authorizers.
    member authorizer_result_ttl_in_seconds : ::Int32, "authorizerResultTtlInSeconds"

    # The authorizer type. Specify REQUEST for a Lambda function using
    # incoming request parameters. Specify JWT to use JSON Web Tokens
    # (supported only for HTTP APIs).
    member authorizer_type : (AWS::ApiGatewayV2::AuthorizerType | ::String), "authorizerType", converter: AWS::ApiGatewayV2::Converters::AuthorizerType

    # The authorizer's Uniform Resource Identifier (URI). For REQUEST
    # authorizers, this must be a well-formed Lambda function URI, for
    # example,
    # arn:aws:apigateway:us-west-2:lambda:path/2015-03-31/functions/arn:aws:lambda:us-west-2:{account_id}:function:{lambda_function_name}/invocations.
    # In general, the URI has this form:
    # arn:aws:apigateway:{region}:lambda:path/{service_api} , where {region}
    # is the same as the region hosting the Lambda function, path indicates
    # that the remaining substring in the URI should be treated as the path
    # to the resource, including the initial /. For Lambda functions, this
    # is usually of the form
    # /2015-03-31/functions/[FunctionARN]/invocations. Supported only for
    # REQUEST authorizers.
    member authorizer_uri : ::String, "authorizerUri"

    # Specifies whether a Lambda authorizer returns a response in a simple
    # format. If enabled, the Lambda authorizer can return a boolean value
    # instead of an IAM policy. Supported only for HTTP APIs. To learn more,
    # see [Working with AWS Lambda authorizers for HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-lambda-authorizer.html)
    member enable_simple_responses : ::Bool, "enableSimpleResponses"

    # The identity source for which authorization is requested.
    #
    # For a REQUEST authorizer, this is optional. The value is a set of one
    # or more mapping expressions of the specified request parameters. The
    # identity source can be headers, query string parameters, stage
    # variables, and context parameters. For example, if an Auth header and
    # a Name query string parameter are defined as identity sources, this
    # value is route.request.header.Auth, route.request.querystring.Name for
    # WebSocket APIs. For HTTP APIs, use selection expressions prefixed with
    # $, for example, $request.header.Auth, $request.querystring.Name. These
    # parameters are used to perform runtime validation for Lambda-based
    # authorizers by verifying all of the identity-related request
    # parameters are present in the request, not null, and non-empty. Only
    # when this is true does the authorizer invoke the authorizer Lambda
    # function. Otherwise, it returns a 401 Unauthorized response without
    # calling the Lambda function. For HTTP APIs, identity sources are also
    # used as the cache key when caching is enabled. To learn more, see
    # [Working with AWS Lambda authorizers for HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-lambda-authorizer.html).
    #
    # For JWT, a single entry that specifies where to extract the JSON Web
    # Token (JWT) from inbound requests. Currently only header-based and
    # query parameter-based selections are supported, for example
    # $request.header.Authorization.
    member identity_source : ::Array(::String), "identitySource"

    # The validation expression does not apply to the REQUEST authorizer.
    member identity_validation_expression : ::String, "identityValidationExpression"

    # Represents the configuration of a JWT authorizer. Required for the JWT
    # authorizer type. Supported only for HTTP APIs.
    member jwt_configuration : AWS::ApiGatewayV2::JWTConfiguration, "jwtConfiguration"

    # **Required.**
    # The name of the authorizer.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # The authorizer type. Specify REQUEST for a Lambda function using
  # incoming request parameters. Specify JWT to use JSON Web Tokens
  # (supported only for HTTP APIs).
  ::AWS::Core.define_aws_enum(::AWS::ApiGatewayV2::AuthorizerType, AuthorizerType,
    {Request, "REQUEST", ""},
    {Jwt, "JWT", ""},
  )

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the error encountered.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request is not valid, for example, the input is incomplete or
  # incorrect. See the accompanying error message for details.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  # The configuration for using Amazon Cognito user pools to control access
  # to your portal.
  class CognitoConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app client ID.
    member app_client_id : ::String, "appClientId", required: true

    # **Required.**
    # The user pool ARN.
    member user_pool_arn : ::String, "userPoolArn", required: true

    # **Required.**
    # The user pool domain.
    member user_pool_domain : ::String, "userPoolDomain", required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the error encountered.
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested operation would cause a conflict with the current state of
  # a service resource associated with the request. Resolve the conflict
  # before retrying this request. See the accompanying error message for
  # details.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Represents a connection type.
  ::AWS::Core.define_aws_enum(::AWS::ApiGatewayV2::ConnectionType, ConnectionType,
    {Internet, "INTERNET", ""},
    {VpcLink, "VPC_LINK", ""},
  )

  # Specifies how to handle response payload content type conversions.
  # Supported only for WebSocket APIs.
  ::AWS::Core.define_aws_enum(::AWS::ApiGatewayV2::ContentHandlingStrategy, ContentHandlingStrategy,
    {ConvertToBinary, "CONVERT_TO_BINARY", ""},
    {ConvertToText, "CONVERT_TO_TEXT", ""},
  )

  # Represents a CORS configuration. Supported only for HTTP APIs. See
  # [Configuring
  # CORS](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-cors.html)
  # for more information.
  class Cors
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether credentials are included in the CORS request.
    # Supported only for HTTP APIs.
    member allow_credentials : ::Bool, "allowCredentials"

    # Represents a collection of allowed headers. Supported only for HTTP
    # APIs.
    member allow_headers : ::Array(::String), "allowHeaders"

    # Represents a collection of allowed HTTP methods. Supported only for
    # HTTP APIs.
    member allow_methods : ::Array(::String), "allowMethods"

    # Represents a collection of allowed origins. Supported only for HTTP
    # APIs.
    member allow_origins : ::Array(::String), "allowOrigins"

    # Represents a collection of exposed headers. Supported only for HTTP
    # APIs.
    member expose_headers : ::Array(::String), "exposeHeaders"

    # The number of seconds that the browser should cache preflight request
    # results. Supported only for HTTP APIs.
    member max_age : ::Int32, "maxAge"

    define_shape_methods
  end

  # Creates a new ApiMapping resource to represent an API mapping.
  class CreateApiMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "apiId", required: true

    # The API mapping key.
    member api_mapping_key : ::String, "apiMappingKey"

    # **Required.**
    # The domain name.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The API stage.
    member stage : ::String, "stage", required: true

    define_shape_methods
  end

  class CreateApiMappingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The API identifier.
    member api_id : ::String, "apiId"

    # The API mapping identifier.
    member api_mapping_id : ::String, "apiMappingId"

    # The API mapping key.
    member api_mapping_key : ::String, "apiMappingKey"

    # The API stage.
    member stage : ::String, "stage"

    define_shape_methods
  end

  # Creates a new Api resource to represent an API.
  class CreateApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An API key selection expression. Supported only for WebSocket APIs.
    # See [API Key Selection
    # Expressions](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-api-selection-expressions.html#apigateway-websocket-api-apikey-selection-expressions).
    member api_key_selection_expression : ::String, "apiKeySelectionExpression"

    # A CORS configuration. Supported only for HTTP APIs. See [Configuring
    # CORS](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-cors.html)
    # for more information.
    member cors_configuration : AWS::ApiGatewayV2::Cors, "corsConfiguration"

    # This property is part of quick create. It specifies the credentials
    # required for the integration, if any. For a Lambda integration, three
    # options are available. To specify an IAM Role for API Gateway to
    # assume, use the role's Amazon Resource Name (ARN). To require that the
    # caller's identity be passed through from the request, specify
    # arn:aws:iam::*:user/*. To use resource-based permissions on supported
    # AWS services, specify null. Currently, this property is not used for
    # HTTP integrations. Supported only for HTTP APIs.
    member credentials_arn : ::String, "credentialsArn"

    # The description of the API.
    member description : ::String, "description"

    # Avoid validating models when creating a deployment. Supported only for
    # WebSocket APIs.
    member disable_schema_validation : ::Bool, "disableSchemaValidation"

    # Specifies whether clients can invoke your API by using the default
    # execute-api endpoint. By default, clients can invoke your API with the
    # default https://{api_id}.execute-api.{region}.amazonaws.com endpoint.
    # To require that clients use a custom domain name to invoke your API,
    # disable the default endpoint.
    member disable_execute_api_endpoint : ::Bool, "disableExecuteApiEndpoint"

    # The IP address types that can invoke the API.
    member ip_address_type : (AWS::ApiGatewayV2::IpAddressType | ::String), "ipAddressType", converter: AWS::ApiGatewayV2::Converters::IpAddressType

    # **Required.**
    # The name of the API.
    member name : ::String, "name", required: true

    # **Required.**
    # The API protocol.
    member protocol_type : (AWS::ApiGatewayV2::ProtocolType | ::String), "protocolType", converter: AWS::ApiGatewayV2::Converters::ProtocolType, required: true

    # This property is part of quick create. If you don't specify a
    # routeKey, a default route of $default is created. The $default route
    # acts as a catch-all for any request made to your API, for a particular
    # stage. The $default route key can't be modified. You can add routes
    # after creating the API, and you can update the route keys of
    # additional routes. Supported only for HTTP APIs.
    member route_key : ::String, "routeKey"

    # The route selection expression for the API. For HTTP APIs, the
    # routeSelectionExpression must be ${request.method} ${request.path}. If
    # not provided, this will be the default for HTTP APIs. This property is
    # required for WebSocket APIs.
    member route_selection_expression : ::String, "routeSelectionExpression"

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    # This property is part of quick create. Quick create produces an API
    # with an integration, a default catch-all route, and a default stage
    # which is configured to automatically deploy changes. For HTTP
    # integrations, specify a fully qualified URL. For Lambda integrations,
    # specify a function ARN. The type of the integration will be HTTP_PROXY
    # or AWS_PROXY, respectively. Supported only for HTTP APIs.
    member target : ::String, "target"

    # A version identifier for the API.
    member version : ::String, "version"

    define_shape_methods
  end

  class CreateApiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URI of the API, of the form
    # {api-id}.execute-api.{region}.amazonaws.com. The stage name is
    # typically appended to this URI to form a complete path to a deployed
    # API stage.
    member api_endpoint : ::String, "apiEndpoint"

    # Specifies whether an API is managed by API Gateway. You can't update
    # or delete a managed API by using API Gateway. A managed API can be
    # deleted only through the tooling or service that created it.
    member api_gateway_managed : ::Bool, "apiGatewayManaged"

    # The API ID.
    member api_id : ::String, "apiId"

    # An API key selection expression. Supported only for WebSocket APIs.
    # See [API Key Selection
    # Expressions](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-api-selection-expressions.html#apigateway-websocket-api-apikey-selection-expressions).
    member api_key_selection_expression : ::String, "apiKeySelectionExpression"

    # A CORS configuration. Supported only for HTTP APIs.
    member cors_configuration : AWS::ApiGatewayV2::Cors, "corsConfiguration"

    # The timestamp when the API was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter

    # The description of the API.
    member description : ::String, "description"

    # Avoid validating models when creating a deployment. Supported only for
    # WebSocket APIs.
    member disable_schema_validation : ::Bool, "disableSchemaValidation"

    # Specifies whether clients can invoke your API by using the default
    # execute-api endpoint. By default, clients can invoke your API with the
    # default https://{api_id}.execute-api.{region}.amazonaws.com endpoint.
    # To require that clients use a custom domain name to invoke your API,
    # disable the default endpoint.
    member disable_execute_api_endpoint : ::Bool, "disableExecuteApiEndpoint"

    # The validation information during API import. This may include
    # particular properties of your OpenAPI definition which are ignored
    # during import. Supported only for HTTP APIs.
    member import_info : ::Array(::String), "importInfo"

    # The IP address types that can invoke the API.
    member ip_address_type : (AWS::ApiGatewayV2::IpAddressType | ::String), "ipAddressType", converter: AWS::ApiGatewayV2::Converters::IpAddressType

    # The name of the API.
    member name : ::String, "name"

    # The API protocol.
    member protocol_type : (AWS::ApiGatewayV2::ProtocolType | ::String), "protocolType", converter: AWS::ApiGatewayV2::Converters::ProtocolType

    # The route selection expression for the API. For HTTP APIs, the
    # routeSelectionExpression must be ${request.method} ${request.path}. If
    # not provided, this will be the default for HTTP APIs. This property is
    # required for WebSocket APIs.
    member route_selection_expression : ::String, "routeSelectionExpression"

    # A collection of tags associated with the API.
    member tags : ::Hash(::String, ::String), "tags"

    # A version identifier for the API.
    member version : ::String, "version"

    # The warning messages reported when failonwarnings is turned on during
    # API import.
    member warnings : ::Array(::String), "warnings"

    define_shape_methods
  end

  # Creates a new Authorizer resource to represent an authorizer.
  class CreateAuthorizerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # Specifies the required credentials as an IAM role for API Gateway to
    # invoke the authorizer. To specify an IAM role for API Gateway to
    # assume, use the role's Amazon Resource Name (ARN). To use
    # resource-based permissions on the Lambda function, don't specify this
    # parameter. Supported only for REQUEST authorizers.
    member authorizer_credentials_arn : ::String, "authorizerCredentialsArn"

    # Specifies the format of the payload sent to an HTTP API Lambda
    # authorizer. Required for HTTP API Lambda authorizers. Supported values
    # are 1.0 and 2.0. To learn more, see [Working with AWS Lambda
    # authorizers for HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-lambda-authorizer.html).
    member authorizer_payload_format_version : ::String, "authorizerPayloadFormatVersion"

    # The time to live (TTL) for cached authorizer results, in seconds. If
    # it equals 0, authorization caching is disabled. If it is greater than
    # 0, API Gateway caches authorizer responses. The maximum value is 3600,
    # or 1 hour. Supported only for HTTP API Lambda authorizers.
    member authorizer_result_ttl_in_seconds : ::Int32, "authorizerResultTtlInSeconds"

    # **Required.**
    # The authorizer type. Specify REQUEST for a Lambda function using
    # incoming request parameters. Specify JWT to use JSON Web Tokens
    # (supported only for HTTP APIs).
    member authorizer_type : (AWS::ApiGatewayV2::AuthorizerType | ::String), "authorizerType", converter: AWS::ApiGatewayV2::Converters::AuthorizerType, required: true

    # The authorizer's Uniform Resource Identifier (URI). For REQUEST
    # authorizers, this must be a well-formed Lambda function URI, for
    # example,
    # arn:aws:apigateway:us-west-2:lambda:path/2015-03-31/functions/arn:aws:lambda:us-west-2:{account_id}:function:{lambda_function_name}/invocations.
    # In general, the URI has this form:
    # arn:aws:apigateway:{region}:lambda:path/{service_api} , where {region}
    # is the same as the region hosting the Lambda function, path indicates
    # that the remaining substring in the URI should be treated as the path
    # to the resource, including the initial /. For Lambda functions, this
    # is usually of the form
    # /2015-03-31/functions/[FunctionARN]/invocations. Supported only for
    # REQUEST authorizers.
    member authorizer_uri : ::String, "authorizerUri"

    # Specifies whether a Lambda authorizer returns a response in a simple
    # format. By default, a Lambda authorizer must return an IAM policy. If
    # enabled, the Lambda authorizer can return a boolean value instead of
    # an IAM policy. Supported only for HTTP APIs. To learn more, see
    # [Working with AWS Lambda authorizers for HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-lambda-authorizer.html)
    member enable_simple_responses : ::Bool, "enableSimpleResponses"

    # **Required.**
    # The identity source for which authorization is requested.
    #
    # For a REQUEST authorizer, this is optional. The value is a set of one
    # or more mapping expressions of the specified request parameters. The
    # identity source can be headers, query string parameters, stage
    # variables, and context parameters. For example, if an Auth header and
    # a Name query string parameter are defined as identity sources, this
    # value is route.request.header.Auth, route.request.querystring.Name for
    # WebSocket APIs. For HTTP APIs, use selection expressions prefixed with
    # $, for example, $request.header.Auth, $request.querystring.Name. These
    # parameters are used to perform runtime validation for Lambda-based
    # authorizers by verifying all of the identity-related request
    # parameters are present in the request, not null, and non-empty. Only
    # when this is true does the authorizer invoke the authorizer Lambda
    # function. Otherwise, it returns a 401 Unauthorized response without
    # calling the Lambda function. For HTTP APIs, identity sources are also
    # used as the cache key when caching is enabled. To learn more, see
    # [Working with AWS Lambda authorizers for HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-lambda-authorizer.html).
    #
    # For JWT, a single entry that specifies where to extract the JSON Web
    # Token (JWT) from inbound requests. Currently only header-based and
    # query parameter-based selections are supported, for example
    # $request.header.Authorization.
    member identity_source : ::Array(::String), "identitySource", required: true

    # This parameter is not used.
    member identity_validation_expression : ::String, "identityValidationExpression"

    # Represents the configuration of a JWT authorizer. Required for the JWT
    # authorizer type. Supported only for HTTP APIs.
    member jwt_configuration : AWS::ApiGatewayV2::JWTConfiguration, "jwtConfiguration"

    # **Required.**
    # The name of the authorizer.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class CreateAuthorizerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the required credentials as an IAM role for API Gateway to
    # invoke the authorizer. To specify an IAM role for API Gateway to
    # assume, use the role's Amazon Resource Name (ARN). To use
    # resource-based permissions on the Lambda function, don't specify this
    # parameter. Supported only for REQUEST authorizers.
    member authorizer_credentials_arn : ::String, "authorizerCredentialsArn"

    # The authorizer identifier.
    member authorizer_id : ::String, "authorizerId"

    # Specifies the format of the payload sent to an HTTP API Lambda
    # authorizer. Required for HTTP API Lambda authorizers. Supported values
    # are 1.0 and 2.0. To learn more, see [Working with AWS Lambda
    # authorizers for HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-lambda-authorizer.html).
    member authorizer_payload_format_version : ::String, "authorizerPayloadFormatVersion"

    # The time to live (TTL) for cached authorizer results, in seconds. If
    # it equals 0, authorization caching is disabled. If it is greater than
    # 0, API Gateway caches authorizer responses. The maximum value is 3600,
    # or 1 hour. Supported only for HTTP API Lambda authorizers.
    member authorizer_result_ttl_in_seconds : ::Int32, "authorizerResultTtlInSeconds"

    # The authorizer type. Specify REQUEST for a Lambda function using
    # incoming request parameters. Specify JWT to use JSON Web Tokens
    # (supported only for HTTP APIs).
    member authorizer_type : (AWS::ApiGatewayV2::AuthorizerType | ::String), "authorizerType", converter: AWS::ApiGatewayV2::Converters::AuthorizerType

    # The authorizer's Uniform Resource Identifier (URI). For REQUEST
    # authorizers, this must be a well-formed Lambda function URI, for
    # example,
    # arn:aws:apigateway:us-west-2:lambda:path/2015-03-31/functions/arn:aws:lambda:us-west-2:{account_id}:function:{lambda_function_name}/invocations.
    # In general, the URI has this form:
    # arn:aws:apigateway:{region}:lambda:path/{service_api} , where {region}
    # is the same as the region hosting the Lambda function, path indicates
    # that the remaining substring in the URI should be treated as the path
    # to the resource, including the initial /. For Lambda functions, this
    # is usually of the form
    # /2015-03-31/functions/[FunctionARN]/invocations. Supported only for
    # REQUEST authorizers.
    member authorizer_uri : ::String, "authorizerUri"

    # Specifies whether a Lambda authorizer returns a response in a simple
    # format. If enabled, the Lambda authorizer can return a boolean value
    # instead of an IAM policy. Supported only for HTTP APIs. To learn more,
    # see [Working with AWS Lambda authorizers for HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-lambda-authorizer.html)
    member enable_simple_responses : ::Bool, "enableSimpleResponses"

    # The identity source for which authorization is requested.
    #
    # For a REQUEST authorizer, this is optional. The value is a set of one
    # or more mapping expressions of the specified request parameters. The
    # identity source can be headers, query string parameters, stage
    # variables, and context parameters. For example, if an Auth header and
    # a Name query string parameter are defined as identity sources, this
    # value is route.request.header.Auth, route.request.querystring.Name for
    # WebSocket APIs. For HTTP APIs, use selection expressions prefixed with
    # $, for example, $request.header.Auth, $request.querystring.Name. These
    # parameters are used to perform runtime validation for Lambda-based
    # authorizers by verifying all of the identity-related request
    # parameters are present in the request, not null, and non-empty. Only
    # when this is true does the authorizer invoke the authorizer Lambda
    # function. Otherwise, it returns a 401 Unauthorized response without
    # calling the Lambda function. For HTTP APIs, identity sources are also
    # used as the cache key when caching is enabled. To learn more, see
    # [Working with AWS Lambda authorizers for HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-lambda-authorizer.html).
    #
    # For JWT, a single entry that specifies where to extract the JSON Web
    # Token (JWT) from inbound requests. Currently only header-based and
    # query parameter-based selections are supported, for example
    # $request.header.Authorization.
    member identity_source : ::Array(::String), "identitySource"

    # The validation expression does not apply to the REQUEST authorizer.
    member identity_validation_expression : ::String, "identityValidationExpression"

    # Represents the configuration of a JWT authorizer. Required for the JWT
    # authorizer type. Supported only for HTTP APIs.
    member jwt_configuration : AWS::ApiGatewayV2::JWTConfiguration, "jwtConfiguration"

    # The name of the authorizer.
    member name : ::String, "name"

    define_shape_methods
  end

  # Creates a new Deployment resource to represent a deployment.
  class CreateDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # The description for the deployment resource.
    member description : ::String, "description"

    # The name of the Stage resource for the Deployment resource to create.
    member stage_name : ::String, "stageName"

    define_shape_methods
  end

  class CreateDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether a deployment was automatically released.
    member auto_deployed : ::Bool, "autoDeployed"

    # The date and time when the Deployment resource was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter

    # The identifier for the deployment.
    member deployment_id : ::String, "deploymentId"

    # The status of the deployment: PENDING, FAILED, or SUCCEEDED.
    member deployment_status : (AWS::ApiGatewayV2::DeploymentStatus | ::String), "deploymentStatus", converter: AWS::ApiGatewayV2::Converters::DeploymentStatus

    # May contain additional feedback on the status of an API deployment.
    member deployment_status_message : ::String, "deploymentStatusMessage"

    # The description for the deployment.
    member description : ::String, "description"

    define_shape_methods
  end

  # Creates a new DomainName resource to represent a domain name.
  class CreateDomainNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain name.
    member domain_name : ::String, "domainName", required: true

    # The domain name configurations.
    member domain_name_configurations : ::Array(AWS::ApiGatewayV2::DomainNameConfiguration), "domainNameConfigurations"

    # The mutual TLS authentication configuration for a custom domain name.
    member mutual_tls_authentication : AWS::ApiGatewayV2::MutualTlsAuthenticationInput, "mutualTlsAuthentication"

    # The routing mode.
    member routing_mode : (AWS::ApiGatewayV2::RoutingMode | ::String), "routingMode", converter: AWS::ApiGatewayV2::Converters::RoutingMode

    # The collection of tags associated with a domain name.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateDomainNameResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The API mapping selection expression.
    member api_mapping_selection_expression : ::String, "apiMappingSelectionExpression"

    # The name of the DomainName resource.
    member domain_name : ::String, "domainName"

    member domain_name_arn : ::String, "domainNameArn"

    # The domain name configurations.
    member domain_name_configurations : ::Array(AWS::ApiGatewayV2::DomainNameConfiguration), "domainNameConfigurations"

    # The mutual TLS authentication configuration for a custom domain name.
    member mutual_tls_authentication : AWS::ApiGatewayV2::MutualTlsAuthentication, "mutualTlsAuthentication"

    # The routing mode.
    member routing_mode : (AWS::ApiGatewayV2::RoutingMode | ::String), "routingMode", converter: AWS::ApiGatewayV2::Converters::RoutingMode

    # The collection of tags associated with a domain name.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Creates a new Integration resource to represent an integration.
  class CreateIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # The ID of the VPC link for a private integration. Supported only for
    # HTTP APIs.
    member connection_id : ::String, "connectionId"

    # The type of the network connection to the integration endpoint.
    # Specify INTERNET for connections through the public routable internet
    # or VPC_LINK for private connections between API Gateway and resources
    # in a VPC. The default value is INTERNET.
    member connection_type : (AWS::ApiGatewayV2::ConnectionType | ::String), "connectionType", converter: AWS::ApiGatewayV2::Converters::ConnectionType

    # Supported only for WebSocket APIs. Specifies how to handle response
    # payload content type conversions. Supported values are
    # CONVERT_TO_BINARY and CONVERT_TO_TEXT, with the following behaviors:
    #
    # CONVERT_TO_BINARY: Converts a response payload from a Base64-encoded
    # string to the corresponding binary blob.
    #
    # CONVERT_TO_TEXT: Converts a response payload from a binary blob to a
    # Base64-encoded string.
    #
    # If this property is not defined, the response payload will be passed
    # through from the integration response to the route response or method
    # response without modification.
    member content_handling_strategy : (AWS::ApiGatewayV2::ContentHandlingStrategy | ::String), "contentHandlingStrategy", converter: AWS::ApiGatewayV2::Converters::ContentHandlingStrategy

    # Specifies the credentials required for the integration, if any. For
    # AWS integrations, three options are available. To specify an IAM Role
    # for API Gateway to assume, use the role's Amazon Resource Name (ARN).
    # To require that the caller's identity be passed through from the
    # request, specify the string arn:aws:iam::*:user/*. To use
    # resource-based permissions on supported AWS services, specify null.
    member credentials_arn : ::String, "credentialsArn"

    # The description of the integration.
    member description : ::String, "description"

    # Specifies the integration's HTTP method type.
    member integration_method : ::String, "integrationMethod"

    # Supported only for HTTP API AWS_PROXY integrations. Specifies the AWS
    # service action to invoke. To learn more, see [Integration subtype
    # reference](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-develop-integrations-aws-services-reference.html).
    member integration_subtype : ::String, "integrationSubtype"

    # **Required.**
    # The integration type of an integration. One of the following:
    #
    # AWS: for integrating the route or method request with an AWS service
    # action, including the Lambda function-invoking action. With the Lambda
    # function-invoking action, this is referred to as the Lambda custom
    # integration. With any other AWS service action, this is known as AWS
    # integration. Supported only for WebSocket APIs.
    #
    # AWS_PROXY: for integrating the route or method request with a Lambda
    # function or other AWS service action. This integration is also
    # referred to as a Lambda proxy integration.
    #
    # HTTP: for integrating the route or method request with an HTTP
    # endpoint. This integration is also referred to as the HTTP custom
    # integration. Supported only for WebSocket APIs.
    #
    # HTTP_PROXY: for integrating the route or method request with an HTTP
    # endpoint, with the client request passed through as-is. This is also
    # referred to as HTTP proxy integration. For HTTP API private
    # integrations, use an HTTP_PROXY integration.
    #
    # MOCK: for integrating the route or method request with API Gateway as
    # a "loopback" endpoint without invoking any backend. Supported only for
    # WebSocket APIs.
    member integration_type : (AWS::ApiGatewayV2::IntegrationType | ::String), "integrationType", converter: AWS::ApiGatewayV2::Converters::IntegrationType, required: true

    # For a Lambda integration, specify the URI of a Lambda function.
    #
    # For an HTTP integration, specify a fully-qualified URL.
    #
    # For an HTTP API private integration, specify the ARN of an Application
    # Load Balancer listener, Network Load Balancer listener, or AWS Cloud
    # Map service. If you specify the ARN of an AWS Cloud Map service, API
    # Gateway uses DiscoverInstances to identify resources. You can use
    # query parameters to target specific resources. To learn more, see
    # [DiscoverInstances](https://docs.aws.amazon.com/cloud-map/latest/api/API_DiscoverInstances.html).
    # For private integrations, all resources must be owned by the same AWS
    # account.
    member integration_uri : ::String, "integrationUri"

    # Specifies the pass-through behavior for incoming requests based on the
    # Content-Type header in the request, and the available mapping
    # templates specified as the requestTemplates property on the
    # Integration resource. There are three valid values: WHEN_NO_MATCH,
    # WHEN_NO_TEMPLATES, and NEVER. Supported only for WebSocket APIs.
    #
    # WHEN_NO_MATCH passes the request body for unmapped content types
    # through to the integration backend without transformation.
    #
    # NEVER rejects unmapped content types with an HTTP 415 Unsupported
    # Media Type response.
    #
    # WHEN_NO_TEMPLATES allows pass-through when the integration has no
    # content types mapped to templates. However, if there is at least one
    # content type defined, unmapped content types will be rejected with the
    # same HTTP 415 Unsupported Media Type response.
    member passthrough_behavior : (AWS::ApiGatewayV2::PassthroughBehavior | ::String), "passthroughBehavior", converter: AWS::ApiGatewayV2::Converters::PassthroughBehavior

    # Specifies the format of the payload sent to an integration. Required
    # for HTTP APIs. Supported values for Lambda proxy integrations are 1.0
    # and 2.0. For all other integrations, 1.0 is the only supported value.
    # To learn more, see [Working with AWS Lambda proxy integrations for
    # HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-develop-integrations-lambda.html).
    member payload_format_version : ::String, "payloadFormatVersion"

    # For WebSocket APIs, a key-value map specifying request parameters that
    # are passed from the method request to the backend. The key is an
    # integration request parameter name and the associated value is a
    # method request parameter value or static value that must be enclosed
    # within single quotes and pre-encoded as required by the backend. The
    # method request parameter value must match the pattern of
    # method.request.{location}.{name} , where {location} is querystring,
    # path, or header; and {name} must be a valid and unique method request
    # parameter name.
    #
    # For HTTP API integrations with a specified integrationSubtype, request
    # parameters are a key-value map specifying parameters that are passed
    # to AWS_PROXY integrations. You can provide static values, or map
    # request data, stage variables, or context variables that are evaluated
    # at runtime. To learn more, see [Working with AWS service integrations
    # for HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-develop-integrations-aws-services.html).
    #
    # For HTTP API integrations without a specified integrationSubtype
    # request parameters are a key-value map specifying how to transform
    # HTTP requests before sending them to the backend. The key should
    # follow the pattern <action>:<header|querystring|path>.<location> where
    # action can be append, overwrite or remove. For values, you can provide
    # static values, or map request data, stage variables, or context
    # variables that are evaluated at runtime. To learn more, see
    # [Transforming API requests and
    # responses](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-parameter-mapping.html).
    member request_parameters : ::Hash(::String, ::String), "requestParameters"

    # Represents a map of Velocity templates that are applied on the request
    # payload based on the value of the Content-Type header sent by the
    # client. The content type value is the key in this map, and the
    # template (as a String) is the value. Supported only for WebSocket
    # APIs.
    member request_templates : ::Hash(::String, ::String), "requestTemplates"

    # Supported only for HTTP APIs. You use response parameters to transform
    # the HTTP response from a backend integration before returning the
    # response to clients. Specify a key-value map from a selection key to
    # response parameters. The selection key must be a valid HTTP status
    # code within the range of 200-599. Response parameters are a key-value
    # map. The key must match pattern <action>:<header>.<location> or
    # overwrite.statuscode. The action can be append, overwrite or remove.
    # The value can be a static value, or map to response data, stage
    # variables, or context variables that are evaluated at runtime. To
    # learn more, see [Transforming API requests and
    # responses](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-parameter-mapping.html).
    member response_parameters : ::Hash(::String, ::Hash(::String, ::String)), "responseParameters"

    # The template selection expression for the integration.
    member template_selection_expression : ::String, "templateSelectionExpression"

    # Custom timeout between 50 and 29,000 milliseconds for WebSocket APIs
    # and between 50 and 30,000 milliseconds for HTTP APIs. The default
    # timeout is 29 seconds for WebSocket APIs and 30 seconds for HTTP APIs.
    member timeout_in_millis : ::Int32, "timeoutInMillis"

    # The TLS configuration for a private integration. If you specify a TLS
    # configuration, private integration traffic uses the HTTPS protocol.
    # Supported only for HTTP APIs.
    member tls_config : AWS::ApiGatewayV2::TlsConfigInput, "tlsConfig"

    define_shape_methods
  end

  # Creates a new IntegrationResponse resource to represent an integration
  # response.
  class CreateIntegrationResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # Specifies how to handle response payload content type conversions.
    # Supported values are CONVERT_TO_BINARY and CONVERT_TO_TEXT, with the
    # following behaviors:
    #
    # CONVERT_TO_BINARY: Converts a response payload from a Base64-encoded
    # string to the corresponding binary blob.
    #
    # CONVERT_TO_TEXT: Converts a response payload from a binary blob to a
    # Base64-encoded string.
    #
    # If this property is not defined, the response payload will be passed
    # through from the integration response to the route response or method
    # response without modification.
    member content_handling_strategy : (AWS::ApiGatewayV2::ContentHandlingStrategy | ::String), "contentHandlingStrategy", converter: AWS::ApiGatewayV2::Converters::ContentHandlingStrategy

    # **Required.**
    # The integration ID.
    member integration_id : ::String, "IntegrationId", ignore_serialize: true, required: true, http: {location: :label, wire: "IntegrationId"}

    # **Required.**
    # The integration response key.
    member integration_response_key : ::String, "integrationResponseKey", required: true

    # A key-value map specifying response parameters that are passed to the
    # method response from the backend. The key is a method response header
    # parameter name and the mapped value is an integration response header
    # value, a static value enclosed within a pair of single quotes, or a
    # JSON expression from the integration response body. The mapping key
    # must match the pattern of method.response.header.{name}, where {name}
    # is a valid and unique header name. The mapped non-static value must
    # match the pattern of integration.response.header.{name} or
    # integration.response.body.{JSON-expression}, where {name} is a valid
    # and unique response header name and {JSON-expression} is a valid JSON
    # expression without the $ prefix.
    member response_parameters : ::Hash(::String, ::String), "responseParameters"

    # The collection of response templates for the integration response as a
    # string-to-string map of key-value pairs. Response templates are
    # represented as a key/value map, with a content-type as the key and a
    # template as the value.
    member response_templates : ::Hash(::String, ::String), "responseTemplates"

    # The template selection expression for the integration response.
    # Supported only for WebSocket APIs.
    member template_selection_expression : ::String, "templateSelectionExpression"

    define_shape_methods
  end

  class CreateIntegrationResponseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Supported only for WebSocket APIs. Specifies how to handle response
    # payload content type conversions. Supported values are
    # CONVERT_TO_BINARY and CONVERT_TO_TEXT, with the following behaviors:
    #
    # CONVERT_TO_BINARY: Converts a response payload from a Base64-encoded
    # string to the corresponding binary blob.
    #
    # CONVERT_TO_TEXT: Converts a response payload from a binary blob to a
    # Base64-encoded string.
    #
    # If this property is not defined, the response payload will be passed
    # through from the integration response to the route response or method
    # response without modification.
    member content_handling_strategy : (AWS::ApiGatewayV2::ContentHandlingStrategy | ::String), "contentHandlingStrategy", converter: AWS::ApiGatewayV2::Converters::ContentHandlingStrategy

    # The integration response ID.
    member integration_response_id : ::String, "integrationResponseId"

    # The integration response key.
    member integration_response_key : ::String, "integrationResponseKey"

    # A key-value map specifying response parameters that are passed to the
    # method response from the backend. The key is a method response header
    # parameter name and the mapped value is an integration response header
    # value, a static value enclosed within a pair of single quotes, or a
    # JSON expression from the integration response body. The mapping key
    # must match the pattern of method.response.header.{name}, where name is
    # a valid and unique header name. The mapped non-static value must match
    # the pattern of integration.response.header.{name} or
    # integration.response.body.{JSON-expression}, where name is a valid and
    # unique response header name and JSON-expression is a valid JSON
    # expression without the $ prefix.
    member response_parameters : ::Hash(::String, ::String), "responseParameters"

    # The collection of response templates for the integration response as a
    # string-to-string map of key-value pairs. Response templates are
    # represented as a key/value map, with a content-type as the key and a
    # template as the value.
    member response_templates : ::Hash(::String, ::String), "responseTemplates"

    # The template selection expressions for the integration response.
    member template_selection_expression : ::String, "templateSelectionExpression"

    define_shape_methods
  end

  class CreateIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether an integration is managed by API Gateway. If you
    # created an API using using quick create, the resulting integration is
    # managed by API Gateway. You can update a managed integration, but you
    # can't delete it.
    member api_gateway_managed : ::Bool, "apiGatewayManaged"

    # The ID of the VPC link for a private integration. Supported only for
    # HTTP APIs.
    member connection_id : ::String, "connectionId"

    # The type of the network connection to the integration endpoint.
    # Specify INTERNET for connections through the public routable internet
    # or VPC_LINK for private connections between API Gateway and resources
    # in a VPC. The default value is INTERNET.
    member connection_type : (AWS::ApiGatewayV2::ConnectionType | ::String), "connectionType", converter: AWS::ApiGatewayV2::Converters::ConnectionType

    # Supported only for WebSocket APIs. Specifies how to handle response
    # payload content type conversions. Supported values are
    # CONVERT_TO_BINARY and CONVERT_TO_TEXT, with the following behaviors:
    #
    # CONVERT_TO_BINARY: Converts a response payload from a Base64-encoded
    # string to the corresponding binary blob.
    #
    # CONVERT_TO_TEXT: Converts a response payload from a binary blob to a
    # Base64-encoded string.
    #
    # If this property is not defined, the response payload will be passed
    # through from the integration response to the route response or method
    # response without modification.
    member content_handling_strategy : (AWS::ApiGatewayV2::ContentHandlingStrategy | ::String), "contentHandlingStrategy", converter: AWS::ApiGatewayV2::Converters::ContentHandlingStrategy

    # Specifies the credentials required for the integration, if any. For
    # AWS integrations, three options are available. To specify an IAM Role
    # for API Gateway to assume, use the role's Amazon Resource Name (ARN).
    # To require that the caller's identity be passed through from the
    # request, specify the string arn:aws:iam::*:user/*. To use
    # resource-based permissions on supported AWS services, specify null.
    member credentials_arn : ::String, "credentialsArn"

    # Represents the description of an integration.
    member description : ::String, "description"

    # Represents the identifier of an integration.
    member integration_id : ::String, "integrationId"

    # Specifies the integration's HTTP method type.
    member integration_method : ::String, "integrationMethod"

    # The integration response selection expression for the integration.
    # Supported only for WebSocket APIs. See [Integration Response Selection
    # Expressions](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-api-selection-expressions.html#apigateway-websocket-api-integration-response-selection-expressions).
    member integration_response_selection_expression : ::String, "integrationResponseSelectionExpression"

    # Supported only for HTTP API AWS_PROXY integrations. Specifies the AWS
    # service action to invoke. To learn more, see [Integration subtype
    # reference](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-develop-integrations-aws-services-reference.html).
    member integration_subtype : ::String, "integrationSubtype"

    # The integration type of an integration. One of the following:
    #
    # AWS: for integrating the route or method request with an AWS service
    # action, including the Lambda function-invoking action. With the Lambda
    # function-invoking action, this is referred to as the Lambda custom
    # integration. With any other AWS service action, this is known as AWS
    # integration. Supported only for WebSocket APIs.
    #
    # AWS_PROXY: for integrating the route or method request with a Lambda
    # function or other AWS service action. This integration is also
    # referred to as a Lambda proxy integration.
    #
    # HTTP: for integrating the route or method request with an HTTP
    # endpoint. This integration is also referred to as the HTTP custom
    # integration. Supported only for WebSocket APIs.
    #
    # HTTP_PROXY: for integrating the route or method request with an HTTP
    # endpoint, with the client request passed through as-is. This is also
    # referred to as HTTP proxy integration.
    #
    # MOCK: for integrating the route or method request with API Gateway as
    # a "loopback" endpoint without invoking any backend. Supported only for
    # WebSocket APIs.
    member integration_type : (AWS::ApiGatewayV2::IntegrationType | ::String), "integrationType", converter: AWS::ApiGatewayV2::Converters::IntegrationType

    # For a Lambda integration, specify the URI of a Lambda function.
    #
    # For an HTTP integration, specify a fully-qualified URL.
    #
    # For an HTTP API private integration, specify the ARN of an Application
    # Load Balancer listener, Network Load Balancer listener, or AWS Cloud
    # Map service. If you specify the ARN of an AWS Cloud Map service, API
    # Gateway uses DiscoverInstances to identify resources. You can use
    # query parameters to target specific resources. To learn more, see
    # [DiscoverInstances](https://docs.aws.amazon.com/cloud-map/latest/api/API_DiscoverInstances.html).
    # For private integrations, all resources must be owned by the same AWS
    # account.
    member integration_uri : ::String, "integrationUri"

    # Specifies the pass-through behavior for incoming requests based on the
    # Content-Type header in the request, and the available mapping
    # templates specified as the requestTemplates property on the
    # Integration resource. There are three valid values: WHEN_NO_MATCH,
    # WHEN_NO_TEMPLATES, and NEVER. Supported only for WebSocket APIs.
    #
    # WHEN_NO_MATCH passes the request body for unmapped content types
    # through to the integration backend without transformation.
    #
    # NEVER rejects unmapped content types with an HTTP 415 Unsupported
    # Media Type response.
    #
    # WHEN_NO_TEMPLATES allows pass-through when the integration has no
    # content types mapped to templates. However, if there is at least one
    # content type defined, unmapped content types will be rejected with the
    # same HTTP 415 Unsupported Media Type response.
    member passthrough_behavior : (AWS::ApiGatewayV2::PassthroughBehavior | ::String), "passthroughBehavior", converter: AWS::ApiGatewayV2::Converters::PassthroughBehavior

    # Specifies the format of the payload sent to an integration. Required
    # for HTTP APIs. Supported values for Lambda proxy integrations are 1.0
    # and 2.0. For all other integrations, 1.0 is the only supported value.
    # To learn more, see [Working with AWS Lambda proxy integrations for
    # HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-develop-integrations-lambda.html).
    member payload_format_version : ::String, "payloadFormatVersion"

    # For WebSocket APIs, a key-value map specifying request parameters that
    # are passed from the method request to the backend. The key is an
    # integration request parameter name and the associated value is a
    # method request parameter value or static value that must be enclosed
    # within single quotes and pre-encoded as required by the backend. The
    # method request parameter value must match the pattern of
    # method.request.{location}.{name} , where {location} is querystring,
    # path, or header; and {name} must be a valid and unique method request
    # parameter name.
    #
    # For HTTP API integrations with a specified integrationSubtype, request
    # parameters are a key-value map specifying parameters that are passed
    # to AWS_PROXY integrations. You can provide static values, or map
    # request data, stage variables, or context variables that are evaluated
    # at runtime. To learn more, see [Working with AWS service integrations
    # for HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-develop-integrations-aws-services.html).
    #
    # For HTTP API integrations, without a specified integrationSubtype
    # request parameters are a key-value map specifying how to transform
    # HTTP requests before sending them to backend integrations. The key
    # should follow the pattern
    # <action>:<header|querystring|path>.<location>. The action can be
    # append, overwrite or remove. For values, you can provide static
    # values, or map request data, stage variables, or context variables
    # that are evaluated at runtime. To learn more, see [Transforming API
    # requests and
    # responses](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-parameter-mapping.html).
    member request_parameters : ::Hash(::String, ::String), "requestParameters"

    # Represents a map of Velocity templates that are applied on the request
    # payload based on the value of the Content-Type header sent by the
    # client. The content type value is the key in this map, and the
    # template (as a String) is the value. Supported only for WebSocket
    # APIs.
    member request_templates : ::Hash(::String, ::String), "requestTemplates"

    # Supported only for HTTP APIs. You use response parameters to transform
    # the HTTP response from a backend integration before returning the
    # response to clients. Specify a key-value map from a selection key to
    # response parameters. The selection key must be a valid HTTP status
    # code within the range of 200-599. Response parameters are a key-value
    # map. The key must match pattern <action>:<header>.<location> or
    # overwrite.statuscode. The action can be append, overwrite or remove.
    # The value can be a static value, or map to response data, stage
    # variables, or context variables that are evaluated at runtime. To
    # learn more, see [Transforming API requests and
    # responses](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-parameter-mapping.html).
    member response_parameters : ::Hash(::String, ::Hash(::String, ::String)), "responseParameters"

    # The template selection expression for the integration. Supported only
    # for WebSocket APIs.
    member template_selection_expression : ::String, "templateSelectionExpression"

    # Custom timeout between 50 and 29,000 milliseconds for WebSocket APIs
    # and between 50 and 30,000 milliseconds for HTTP APIs. The default
    # timeout is 29 seconds for WebSocket APIs and 30 seconds for HTTP APIs.
    member timeout_in_millis : ::Int32, "timeoutInMillis"

    # The TLS configuration for a private integration. If you specify a TLS
    # configuration, private integration traffic uses the HTTPS protocol.
    # Supported only for HTTP APIs.
    member tls_config : AWS::ApiGatewayV2::TlsConfig, "tlsConfig"

    define_shape_methods
  end

  # Creates a new Model.
  class CreateModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # The content-type for the model, for example, "application/json".
    member content_type : ::String, "contentType"

    # The description of the model.
    member description : ::String, "description"

    # **Required.**
    # The name of the model. Must be alphanumeric.
    member name : ::String, "name", required: true

    # **Required.**
    # The schema for the model. For application/json models, this should be
    # JSON schema draft 4 model.
    member schema : ::String, "schema", required: true

    define_shape_methods
  end

  class CreateModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content-type for the model, for example, "application/json".
    member content_type : ::String, "contentType"

    # The description of the model.
    member description : ::String, "description"

    # The model identifier.
    member model_id : ::String, "modelId"

    # The name of the model. Must be alphanumeric.
    member name : ::String, "name"

    # The schema for the model. For application/json models, this should be
    # JSON schema draft 4 model.
    member schema : ::String, "schema"

    define_shape_methods
  end

  # The request body for the post operation.
  class CreatePortalProductRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A description of the portal product.
    member description : ::String, "description"

    # **Required.**
    # The name of the portal product as it appears in a published portal.
    member display_name : ::String, "displayName", required: true

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreatePortalProductResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the portal product.
    member description : ::String, "description"

    # The display name for the portal product.
    member display_name : ::String, "displayName"

    # The visual ordering of the product pages and product REST endpoint
    # pages in a published portal.
    member display_order : AWS::ApiGatewayV2::DisplayOrder, "displayOrder"

    # The timestamp when the portal product was last modified.
    member last_modified : ::Time, "lastModified", converter: AWS::JSON::DateTimeStringConverter

    # The ARN of the portal product.
    member portal_product_arn : ::String, "portalProductArn"

    # The portal product identifier.
    member portal_product_id : ::String, "portalProductId"

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The request body for the post operation.
  class CreatePortalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The authentication configuration for the portal.
    member authorization : AWS::ApiGatewayV2::Authorization, "authorization", required: true

    # **Required.**
    # The domain configuration for the portal. Use a default domain provided
    # by API Gateway or provide a fully-qualified domain name that you own.
    member endpoint_configuration : AWS::ApiGatewayV2::EndpointConfigurationRequest, "endpointConfiguration", required: true

    # The ARNs of the portal products included in the portal.
    member included_portal_product_arns : ::Array(::String), "includedPortalProductArns"

    # The URI for the portal logo image that is displayed in the portal
    # header.
    member logo_uri : ::String, "logoUri"

    # **Required.**
    # The content of the portal.
    member portal_content : AWS::ApiGatewayV2::PortalContent, "portalContent", required: true

    # The name of the Amazon CloudWatch RUM app monitor for the portal.
    member rum_app_monitor_name : ::String, "rumAppMonitorName"

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreatePortalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The authorization for the portal. Supports Cognito-based user
    # authentication or no authentication.
    member authorization : AWS::ApiGatewayV2::Authorization, "authorization"

    # The endpoint configuration.
    member endpoint_configuration : AWS::ApiGatewayV2::EndpointConfigurationResponse, "endpointConfiguration"

    # The ARNs of the portal products included in the portal.
    member included_portal_product_arns : ::Array(::String), "includedPortalProductArns"

    # The timestamp when the portal configuration was last modified.
    member last_modified : ::Time, "lastModified", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the portal was last published.
    member last_published : ::Time, "lastPublished", converter: AWS::JSON::DateTimeStringConverter

    # A user-written description of the changes made in the last published
    # version of the portal.
    member last_published_description : ::String, "lastPublishedDescription"

    # The ARN of the portal.
    member portal_arn : ::String, "portalArn"

    # The name, description, and theme for the portal.
    member portal_content : AWS::ApiGatewayV2::PortalContent, "portalContent"

    # The portal identifier.
    member portal_id : ::String, "portalId"

    # The current publishing status of the portal.
    member publish_status : (AWS::ApiGatewayV2::PublishStatus | ::String), "publishStatus", converter: AWS::ApiGatewayV2::Converters::PublishStatus

    # The name of the Amazon CloudWatch RUM app monitor.
    member rum_app_monitor_name : ::String, "rumAppMonitorName"

    # Error information for failed portal operations. Contains details about
    # any issues encountered during portal creation or publishing.
    member status_exception : AWS::ApiGatewayV2::StatusException, "statusException"

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The request body for the post operation.
  class CreateProductPageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The content of the product page.
    member display_content : AWS::ApiGatewayV2::DisplayContent, "displayContent", required: true

    # **Required.**
    # The portal product identifier.
    member portal_product_id : ::String, "PortalProductId", ignore_serialize: true, required: true, http: {location: :label, wire: "PortalProductId"}

    define_shape_methods
  end

  class CreateProductPageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content of the product page.
    member display_content : AWS::ApiGatewayV2::DisplayContent, "displayContent"

    # The timestamp when the product page was last modified.
    member last_modified : ::Time, "lastModified", converter: AWS::JSON::DateTimeStringConverter

    # The ARN of the product page.
    member product_page_arn : ::String, "productPageArn"

    # The product page identifier.
    member product_page_id : ::String, "productPageId"

    define_shape_methods
  end

  # The request body for the post operation.
  class CreateProductRestEndpointPageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The content of the product REST endpoint page.
    member display_content : AWS::ApiGatewayV2::EndpointDisplayContent, "displayContent"

    # **Required.**
    # The portal product identifier.
    member portal_product_id : ::String, "PortalProductId", ignore_serialize: true, required: true, http: {location: :label, wire: "PortalProductId"}

    # **Required.**
    # The REST endpoint identifier.
    member rest_endpoint_identifier : AWS::ApiGatewayV2::RestEndpointIdentifier, "restEndpointIdentifier", required: true

    # The try it state of the product REST endpoint page.
    member try_it_state : (AWS::ApiGatewayV2::TryItState | ::String), "tryItState", converter: AWS::ApiGatewayV2::Converters::TryItState

    define_shape_methods
  end

  class CreateProductRestEndpointPageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The display content.
    member display_content : AWS::ApiGatewayV2::EndpointDisplayContentResponse, "displayContent"

    # The timestamp when the product REST endpoint page was last modified.
    member last_modified : ::Time, "lastModified", converter: AWS::JSON::DateTimeStringConverter

    # The ARN of the product REST endpoint page.
    member product_rest_endpoint_page_arn : ::String, "productRestEndpointPageArn"

    # The product REST endpoint page identifier.
    member product_rest_endpoint_page_id : ::String, "productRestEndpointPageId"

    # The REST endpoint identifier.
    member rest_endpoint_identifier : AWS::ApiGatewayV2::RestEndpointIdentifier, "restEndpointIdentifier"

    # The status.
    member status : (AWS::ApiGatewayV2::Status | ::String), "status", converter: AWS::ApiGatewayV2::Converters::Status

    # The status exception information.
    member status_exception : AWS::ApiGatewayV2::StatusException, "statusException"

    # The try it state.
    member try_it_state : (AWS::ApiGatewayV2::TryItState | ::String), "tryItState", converter: AWS::ApiGatewayV2::Converters::TryItState

    define_shape_methods
  end

  # Creates a new Route resource to represent a route.
  class CreateRouteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # Specifies whether an API key is required for the route. Supported only
    # for WebSocket APIs.
    member api_key_required : ::Bool, "apiKeyRequired"

    # The authorization scopes supported by this route.
    member authorization_scopes : ::Array(::String), "authorizationScopes"

    # The authorization type for the route. For WebSocket APIs, valid values
    # are NONE for open access, AWS_IAM for using AWS IAM permissions, and
    # CUSTOM for using a Lambda authorizer For HTTP APIs, valid values are
    # NONE for open access, JWT for using JSON Web Tokens, AWS_IAM for using
    # AWS IAM permissions, and CUSTOM for using a Lambda authorizer.
    member authorization_type : (AWS::ApiGatewayV2::AuthorizationType | ::String), "authorizationType", converter: AWS::ApiGatewayV2::Converters::AuthorizationType

    # The identifier of the Authorizer resource to be associated with this
    # route. The authorizer identifier is generated by API Gateway when you
    # created the authorizer.
    member authorizer_id : ::String, "authorizerId"

    # The model selection expression for the route. Supported only for
    # WebSocket APIs.
    member model_selection_expression : ::String, "modelSelectionExpression"

    # The operation name for the route.
    member operation_name : ::String, "operationName"

    # The request models for the route. Supported only for WebSocket APIs.
    member request_models : ::Hash(::String, ::String), "requestModels"

    # The request parameters for the route. Supported only for WebSocket
    # APIs.
    member request_parameters : ::Hash(::String, AWS::ApiGatewayV2::ParameterConstraints), "requestParameters"

    # **Required.**
    # The route key for the route.
    member route_key : ::String, "routeKey", required: true

    # The route response selection expression for the route. Supported only
    # for WebSocket APIs.
    member route_response_selection_expression : ::String, "routeResponseSelectionExpression"

    # The target for the route.
    member target : ::String, "target"

    define_shape_methods
  end

  # Creates a new RouteResponse resource to represent a route response.
  class CreateRouteResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # The model selection expression for the route response. Supported only
    # for WebSocket APIs.
    member model_selection_expression : ::String, "modelSelectionExpression"

    # The response models for the route response.
    member response_models : ::Hash(::String, ::String), "responseModels"

    # The route response parameters.
    member response_parameters : ::Hash(::String, AWS::ApiGatewayV2::ParameterConstraints), "responseParameters"

    # **Required.**
    # The route ID.
    member route_id : ::String, "RouteId", ignore_serialize: true, required: true, http: {location: :label, wire: "RouteId"}

    # **Required.**
    # The route response key.
    member route_response_key : ::String, "routeResponseKey", required: true

    define_shape_methods
  end

  class CreateRouteResponseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Represents the model selection expression of a route response.
    # Supported only for WebSocket APIs.
    member model_selection_expression : ::String, "modelSelectionExpression"

    # Represents the response models of a route response.
    member response_models : ::Hash(::String, ::String), "responseModels"

    # Represents the response parameters of a route response.
    member response_parameters : ::Hash(::String, AWS::ApiGatewayV2::ParameterConstraints), "responseParameters"

    # Represents the identifier of a route response.
    member route_response_id : ::String, "routeResponseId"

    # Represents the route response key of a route response.
    member route_response_key : ::String, "routeResponseKey"

    define_shape_methods
  end

  class CreateRouteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether a route is managed by API Gateway. If you created an
    # API using quick create, the $default route is managed by API Gateway.
    # You can't modify the $default route key.
    member api_gateway_managed : ::Bool, "apiGatewayManaged"

    # Specifies whether an API key is required for this route. Supported
    # only for WebSocket APIs.
    member api_key_required : ::Bool, "apiKeyRequired"

    # A list of authorization scopes configured on a route. The scopes are
    # used with a JWT authorizer to authorize the method invocation. The
    # authorization works by matching the route scopes against the scopes
    # parsed from the access token in the incoming request. The method
    # invocation is authorized if any route scope matches a claimed scope in
    # the access token. Otherwise, the invocation is not authorized. When
    # the route scope is configured, the client must provide an access token
    # instead of an identity token for authorization purposes.
    member authorization_scopes : ::Array(::String), "authorizationScopes"

    # The authorization type for the route. For WebSocket APIs, valid values
    # are NONE for open access, AWS_IAM for using AWS IAM permissions, and
    # CUSTOM for using a Lambda authorizer For HTTP APIs, valid values are
    # NONE for open access, JWT for using JSON Web Tokens, AWS_IAM for using
    # AWS IAM permissions, and CUSTOM for using a Lambda authorizer.
    member authorization_type : (AWS::ApiGatewayV2::AuthorizationType | ::String), "authorizationType", converter: AWS::ApiGatewayV2::Converters::AuthorizationType

    # The identifier of the Authorizer resource to be associated with this
    # route. The authorizer identifier is generated by API Gateway when you
    # created the authorizer.
    member authorizer_id : ::String, "authorizerId"

    # The model selection expression for the route. Supported only for
    # WebSocket APIs.
    member model_selection_expression : ::String, "modelSelectionExpression"

    # The operation name for the route.
    member operation_name : ::String, "operationName"

    # The request models for the route. Supported only for WebSocket APIs.
    member request_models : ::Hash(::String, ::String), "requestModels"

    # The request parameters for the route. Supported only for WebSocket
    # APIs.
    member request_parameters : ::Hash(::String, AWS::ApiGatewayV2::ParameterConstraints), "requestParameters"

    # The route ID.
    member route_id : ::String, "routeId"

    # The route key for the route.
    member route_key : ::String, "routeKey"

    # The route response selection expression for the route. Supported only
    # for WebSocket APIs.
    member route_response_selection_expression : ::String, "routeResponseSelectionExpression"

    # The target for the route.
    member target : ::String, "target"

    define_shape_methods
  end

  class CreateRoutingRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Represents a routing rule action. The only supported action is
    # invokeApi.
    member actions : ::Array(AWS::ApiGatewayV2::RoutingRuleAction), "actions", required: true

    # **Required.**
    # Represents a condition. Conditions can contain up to two matchHeaders
    # conditions and one matchBasePaths conditions. API Gateway evaluates
    # header conditions and base path conditions together. You can only use
    # AND between header and base path conditions.
    member conditions : ::Array(AWS::ApiGatewayV2::RoutingRuleCondition), "conditions", required: true

    # **Required.**
    # The domain name.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The domain name ID.
    member domain_name_id : ::String, "DomainNameId", ignore_serialize: true, http: {location: :query, wire: "domainNameId"}

    # **Required.**
    # Represents the priority of the routing rule.
    member priority : ::Int32, "priority", required: true

    define_shape_methods
  end

  class CreateRoutingRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Represents a routing rule action. The only supported action is
    # invokeApi.
    member actions : ::Array(AWS::ApiGatewayV2::RoutingRuleAction), "actions"

    # Represents a condition. Conditions can contain up to two matchHeaders
    # conditions and one matchBasePaths conditions. API Gateway evaluates
    # header conditions and base path conditions together. You can only use
    # AND between header and base path conditions.
    member conditions : ::Array(AWS::ApiGatewayV2::RoutingRuleCondition), "conditions"

    # Represents the priority of the routing rule.
    member priority : ::Int32, "priority"

    # The ARN of the domain name.
    member routing_rule_arn : ::String, "routingRuleArn"

    # The routing rule ID.
    member routing_rule_id : ::String, "routingRuleId"

    define_shape_methods
  end

  # Creates a new Stage resource to represent a stage.
  class CreateStageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Settings for logging access in this stage.
    member access_log_settings : AWS::ApiGatewayV2::AccessLogSettings, "accessLogSettings"

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # Specifies whether updates to an API automatically trigger a new
    # deployment. The default value is false.
    member auto_deploy : ::Bool, "autoDeploy"

    # The identifier of a client certificate for a Stage. Supported only for
    # WebSocket APIs.
    member client_certificate_id : ::String, "clientCertificateId"

    # The default route settings for the stage.
    member default_route_settings : AWS::ApiGatewayV2::RouteSettings, "defaultRouteSettings"

    # The deployment identifier of the API stage.
    member deployment_id : ::String, "deploymentId"

    # The description for the API stage.
    member description : ::String, "description"

    # Route settings for the stage, by routeKey.
    member route_settings : ::Hash(::String, AWS::ApiGatewayV2::RouteSettings), "routeSettings"

    # **Required.**
    # The name of the stage.
    member stage_name : ::String, "stageName", required: true

    # A map that defines the stage variables for a Stage. Variable names can
    # have alphanumeric and underscore characters, and the values must match
    # [A-Za-z0-9-._~:/?#&=,]+.
    member stage_variables : ::Hash(::String, ::String), "stageVariables"

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateStageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Settings for logging access in this stage.
    member access_log_settings : AWS::ApiGatewayV2::AccessLogSettings, "accessLogSettings"

    # Specifies whether a stage is managed by API Gateway. If you created an
    # API using quick create, the $default stage is managed by API Gateway.
    # You can't modify the $default stage.
    member api_gateway_managed : ::Bool, "apiGatewayManaged"

    # Specifies whether updates to an API automatically trigger a new
    # deployment. The default value is false.
    member auto_deploy : ::Bool, "autoDeploy"

    # The identifier of a client certificate for a Stage. Supported only for
    # WebSocket APIs.
    member client_certificate_id : ::String, "clientCertificateId"

    # The timestamp when the stage was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter

    # Default route settings for the stage.
    member default_route_settings : AWS::ApiGatewayV2::RouteSettings, "defaultRouteSettings"

    # The identifier of the Deployment that the Stage is associated with.
    # Can't be updated if autoDeploy is enabled.
    member deployment_id : ::String, "deploymentId"

    # The description of the stage.
    member description : ::String, "description"

    # Describes the status of the last deployment of a stage. Supported only
    # for stages with autoDeploy enabled.
    member last_deployment_status_message : ::String, "lastDeploymentStatusMessage"

    # The timestamp when the stage was last updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::DateTimeStringConverter

    # Route settings for the stage, by routeKey.
    member route_settings : ::Hash(::String, AWS::ApiGatewayV2::RouteSettings), "routeSettings"

    # The name of the stage.
    member stage_name : ::String, "stageName"

    # A map that defines the stage variables for a stage resource. Variable
    # names can have alphanumeric and underscore characters, and the values
    # must match [A-Za-z0-9-._~:/?#&=,]+.
    member stage_variables : ::Hash(::String, ::String), "stageVariables"

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Creates a VPC link
  class CreateVpcLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the VPC link.
    member name : ::String, "name", required: true

    # A list of security group IDs for the VPC link.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # **Required.**
    # A list of subnet IDs to include in the VPC link.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # A list of tags.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateVpcLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp when the VPC link was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter

    # The name of the VPC link.
    member name : ::String, "name"

    # A list of security group IDs for the VPC link.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # A list of subnet IDs to include in the VPC link.
    member subnet_ids : ::Array(::String), "subnetIds"

    # Tags for the VPC link.
    member tags : ::Hash(::String, ::String), "tags"

    # The ID of the VPC link.
    member vpc_link_id : ::String, "vpcLinkId"

    # The status of the VPC link.
    member vpc_link_status : (AWS::ApiGatewayV2::VpcLinkStatus | ::String), "vpcLinkStatus", converter: AWS::ApiGatewayV2::Converters::VpcLinkStatus

    # A message summarizing the cause of the status of the VPC link.
    member vpc_link_status_message : ::String, "vpcLinkStatusMessage"

    # The version of the VPC link.
    member vpc_link_version : (AWS::ApiGatewayV2::VpcLinkVersion | ::String), "vpcLinkVersion", converter: AWS::ApiGatewayV2::Converters::VpcLinkVersion

    define_shape_methods
  end

  # Represents custom colors for a published portal.
  class CustomColors
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Represents the accent color.
    member accent_color : ::String, "accentColor", required: true

    # **Required.**
    # Represents the background color.
    member background_color : ::String, "backgroundColor", required: true

    # **Required.**
    # The errorValidationColor.
    member error_validation_color : ::String, "errorValidationColor", required: true

    # **Required.**
    # Represents the header color.
    member header_color : ::String, "headerColor", required: true

    # **Required.**
    # Represents the navigation color.
    member navigation_color : ::String, "navigationColor", required: true

    # **Required.**
    # Represents the text color.
    member text_color : ::String, "textColor", required: true

    define_shape_methods
  end

  class DeleteAccessLogSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # **Required.**
    # The stage name. Stage names can only contain alphanumeric characters,
    # hyphens, and underscores. Maximum length is 128 characters.
    member stage_name : ::String, "StageName", ignore_serialize: true, required: true, http: {location: :label, wire: "StageName"}

    define_shape_methods
  end

  class DeleteApiMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API mapping identifier.
    member api_mapping_id : ::String, "ApiMappingId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiMappingId"}

    # **Required.**
    # The domain name.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  class DeleteApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    define_shape_methods
  end

  class DeleteAuthorizerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # **Required.**
    # The authorizer identifier.
    member authorizer_id : ::String, "AuthorizerId", ignore_serialize: true, required: true, http: {location: :label, wire: "AuthorizerId"}

    define_shape_methods
  end

  class DeleteCorsConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    define_shape_methods
  end

  class DeleteDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # **Required.**
    # The deployment ID.
    member deployment_id : ::String, "DeploymentId", ignore_serialize: true, required: true, http: {location: :label, wire: "DeploymentId"}

    define_shape_methods
  end

  class DeleteDomainNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain name.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  class DeleteIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # **Required.**
    # The integration ID.
    member integration_id : ::String, "IntegrationId", ignore_serialize: true, required: true, http: {location: :label, wire: "IntegrationId"}

    define_shape_methods
  end

  class DeleteIntegrationResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # **Required.**
    # The integration ID.
    member integration_id : ::String, "IntegrationId", ignore_serialize: true, required: true, http: {location: :label, wire: "IntegrationId"}

    # **Required.**
    # The integration response ID.
    member integration_response_id : ::String, "IntegrationResponseId", ignore_serialize: true, required: true, http: {location: :label, wire: "IntegrationResponseId"}

    define_shape_methods
  end

  class DeleteModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # **Required.**
    # The model ID.
    member model_id : ::String, "ModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "ModelId"}

    define_shape_methods
  end

  class DeletePortalProductRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The portal product identifier.
    member portal_product_id : ::String, "PortalProductId", ignore_serialize: true, required: true, http: {location: :label, wire: "PortalProductId"}

    define_shape_methods
  end

  class DeletePortalProductSharingPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The portal product identifier.
    member portal_product_id : ::String, "PortalProductId", ignore_serialize: true, required: true, http: {location: :label, wire: "PortalProductId"}

    define_shape_methods
  end

  class DeletePortalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The portal identifier.
    member portal_id : ::String, "PortalId", ignore_serialize: true, required: true, http: {location: :label, wire: "PortalId"}

    define_shape_methods
  end

  class DeleteProductPageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The portal product identifier.
    member portal_product_id : ::String, "PortalProductId", ignore_serialize: true, required: true, http: {location: :label, wire: "PortalProductId"}

    # **Required.**
    # The portal product identifier.
    member product_page_id : ::String, "ProductPageId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProductPageId"}

    define_shape_methods
  end

  class DeleteProductRestEndpointPageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The portal product identifier.
    member portal_product_id : ::String, "PortalProductId", ignore_serialize: true, required: true, http: {location: :label, wire: "PortalProductId"}

    # **Required.**
    # The product REST endpoint identifier.
    member product_rest_endpoint_page_id : ::String, "ProductRestEndpointPageId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProductRestEndpointPageId"}

    define_shape_methods
  end

  class DeleteRouteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # **Required.**
    # The route ID.
    member route_id : ::String, "RouteId", ignore_serialize: true, required: true, http: {location: :label, wire: "RouteId"}

    define_shape_methods
  end

  class DeleteRouteRequestParameterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # **Required.**
    # The route request parameter key.
    member request_parameter_key : ::String, "RequestParameterKey", ignore_serialize: true, required: true, http: {location: :label, wire: "RequestParameterKey"}

    # **Required.**
    # The route ID.
    member route_id : ::String, "RouteId", ignore_serialize: true, required: true, http: {location: :label, wire: "RouteId"}

    define_shape_methods
  end

  class DeleteRouteResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # **Required.**
    # The route ID.
    member route_id : ::String, "RouteId", ignore_serialize: true, required: true, http: {location: :label, wire: "RouteId"}

    # **Required.**
    # The route response ID.
    member route_response_id : ::String, "RouteResponseId", ignore_serialize: true, required: true, http: {location: :label, wire: "RouteResponseId"}

    define_shape_methods
  end

  class DeleteRouteSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # **Required.**
    # The route key.
    member route_key : ::String, "RouteKey", ignore_serialize: true, required: true, http: {location: :label, wire: "RouteKey"}

    # **Required.**
    # The stage name. Stage names can only contain alphanumeric characters,
    # hyphens, and underscores. Maximum length is 128 characters.
    member stage_name : ::String, "StageName", ignore_serialize: true, required: true, http: {location: :label, wire: "StageName"}

    define_shape_methods
  end

  class DeleteRoutingRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain name.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The domain name ID.
    member domain_name_id : ::String, "DomainNameId", ignore_serialize: true, http: {location: :query, wire: "domainNameId"}

    # **Required.**
    # The routing rule ID.
    member routing_rule_id : ::String, "RoutingRuleId", ignore_serialize: true, required: true, http: {location: :label, wire: "RoutingRuleId"}

    define_shape_methods
  end

  class DeleteStageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # **Required.**
    # The stage name. Stage names can only contain alphanumeric characters,
    # hyphens, and underscores. Maximum length is 128 characters.
    member stage_name : ::String, "StageName", ignore_serialize: true, required: true, http: {location: :label, wire: "StageName"}

    define_shape_methods
  end

  class DeleteVpcLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the VPC link.
    member vpc_link_id : ::String, "VpcLinkId", ignore_serialize: true, required: true, http: {location: :label, wire: "VpcLinkId"}

    define_shape_methods
  end

  class DeleteVpcLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An immutable representation of an API that can be called by users. A
  # Deployment must be associated with a Stage for it to be callable over
  # the internet.
  class Deployment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether a deployment was automatically released.
    member auto_deployed : ::Bool, "autoDeployed"

    # The date and time when the Deployment resource was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter

    # The identifier for the deployment.
    member deployment_id : ::String, "deploymentId"

    # The status of the deployment: PENDING, FAILED, or SUCCEEDED.
    member deployment_status : (AWS::ApiGatewayV2::DeploymentStatus | ::String), "deploymentStatus", converter: AWS::ApiGatewayV2::Converters::DeploymentStatus

    # May contain additional feedback on the status of an API deployment.
    member deployment_status_message : ::String, "deploymentStatusMessage"

    # The description for the deployment.
    member description : ::String, "description"

    define_shape_methods
  end

  # Represents a deployment status.
  ::AWS::Core.define_aws_enum(::AWS::ApiGatewayV2::DeploymentStatus, DeploymentStatus,
    {Pending, "PENDING", ""},
    {Failed, "FAILED", ""},
    {Deployed, "DEPLOYED", ""},
  )

  class DisablePortalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The portal identifier.
    member portal_id : ::String, "PortalId", ignore_serialize: true, required: true, http: {location: :label, wire: "PortalId"}

    define_shape_methods
  end

  # The content of the product page.
  class DisplayContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The body.
    member body : ::String, "body", required: true

    # **Required.**
    # The title.
    member title : ::String, "title", required: true

    define_shape_methods
  end

  # Contains any values that override the default configuration generated
  # from API Gateway.
  class DisplayContentOverrides
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # By default, this is the documentation of your REST API from API
    # Gateway. You can provide custom documentation to override this value.
    member body : ::String, "body"

    # The URL for your REST API. By default, API Gateway uses the default
    # execute API endpoint. You can provide a custom domain to override this
    # value.
    member endpoint : ::String, "endpoint"

    # The operation name of the product REST endpoint.
    member operation_name : ::String, "operationName"

    define_shape_methods
  end

  # The display order.
  class DisplayOrder
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Represents a list of sections which include section name and list of
    # product REST endpoints for a product.
    member contents : ::Array(AWS::ApiGatewayV2::Section), "contents"

    # The ARN of the overview page.
    member overview_page_arn : ::String, "overviewPageArn"

    # The product page ARNs.
    member product_page_arns : ::Array(::String), "productPageArns"

    define_shape_methods
  end

  # Represents a domain name.
  class DomainName
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The API mapping selection expression.
    member api_mapping_selection_expression : ::String, "apiMappingSelectionExpression"

    # **Required.**
    # The name of the DomainName resource.
    member domain_name : ::String, "domainName", required: true

    member domain_name_arn : ::String, "domainNameArn"

    # The domain name configurations.
    member domain_name_configurations : ::Array(AWS::ApiGatewayV2::DomainNameConfiguration), "domainNameConfigurations"

    # The mutual TLS authentication configuration for a custom domain name.
    member mutual_tls_authentication : AWS::ApiGatewayV2::MutualTlsAuthentication, "mutualTlsAuthentication"

    # The routing mode.
    member routing_mode : (AWS::ApiGatewayV2::RoutingMode | ::String), "routingMode", converter: AWS::ApiGatewayV2::Converters::RoutingMode

    # The collection of tags associated with a domain name.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The domain name configuration.
  class DomainNameConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A domain name for the API.
    member api_gateway_domain_name : ::String, "apiGatewayDomainName"

    # An AWS-managed certificate that will be used by the edge-optimized
    # endpoint for this domain name. AWS Certificate Manager is the only
    # supported source.
    member certificate_arn : ::String, "certificateArn"

    # The user-friendly name of the certificate that will be used by the
    # edge-optimized endpoint for this domain name.
    member certificate_name : ::String, "certificateName"

    # The timestamp when the certificate that was used by edge-optimized
    # endpoint for this domain name was uploaded.
    member certificate_upload_date : ::Time, "certificateUploadDate", converter: AWS::JSON::DateTimeStringConverter

    # The status of the domain name migration. The valid values are
    # AVAILABLE, UPDATING, PENDING_CERTIFICATE_REIMPORT, and
    # PENDING_OWNERSHIP_VERIFICATION. If the status is UPDATING, the domain
    # cannot be modified further until the existing operation is complete.
    # If it is AVAILABLE, the domain can be updated.
    member domain_name_status : (AWS::ApiGatewayV2::DomainNameStatus | ::String), "domainNameStatus", converter: AWS::ApiGatewayV2::Converters::DomainNameStatus

    # An optional text message containing detailed information about status
    # of the domain name migration.
    member domain_name_status_message : ::String, "domainNameStatusMessage"

    # The endpoint type.
    member endpoint_type : (AWS::ApiGatewayV2::EndpointType | ::String), "endpointType", converter: AWS::ApiGatewayV2::Converters::EndpointType

    # The Amazon Route 53 Hosted Zone ID of the endpoint.
    member hosted_zone_id : ::String, "hostedZoneId"

    # The IP address types that can invoke the domain name. Use ipv4 to
    # allow only IPv4 addresses to invoke your domain name, or use dualstack
    # to allow both IPv4 and IPv6 addresses to invoke your domain name.
    member ip_address_type : (AWS::ApiGatewayV2::IpAddressType | ::String), "ipAddressType", converter: AWS::ApiGatewayV2::Converters::IpAddressType

    # The Transport Layer Security (TLS) version of the security policy for
    # this domain name. The valid values are TLS_1_0 and TLS_1_2.
    member security_policy : (AWS::ApiGatewayV2::SecurityPolicy | ::String), "securityPolicy", converter: AWS::ApiGatewayV2::Converters::SecurityPolicy

    # The ARN of the public certificate issued by ACM to validate ownership
    # of your custom domain. Only required when configuring mutual TLS and
    # using an ACM imported or private CA certificate ARN as the
    # regionalCertificateArn
    member ownership_verification_certificate_arn : ::String, "ownershipVerificationCertificateArn"

    define_shape_methods
  end

  # The status of the domain name migration. The valid values are AVAILABLE,
  # UPDATING, PENDING_CERTIFICATE_REIMPORT, and
  # PENDING_OWNERSHIP_VERIFICATION. If the status is UPDATING, the domain
  # cannot be modified further until the existing operation is complete. If
  # it is AVAILABLE, the domain can be updated.
  ::AWS::Core.define_aws_enum(::AWS::ApiGatewayV2::DomainNameStatus, DomainNameStatus,
    {Available, "AVAILABLE", ""},
    {Updating, "UPDATING", ""},
    {PendingCertificateReimport, "PENDING_CERTIFICATE_REIMPORT", ""},
    {PendingOwnershipVerification, "PENDING_OWNERSHIP_VERIFICATION", ""},
  )

  # Represents an endpoint configuration.
  class EndpointConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Represents a domain name and certificate for a portal.
    member acm_managed : AWS::ApiGatewayV2::ACMManaged, "acmManaged"

    # Use the default portal domain name that is generated and managed by
    # API Gateway.
    member none : AWS::ApiGatewayV2::None, "none"

    define_shape_methods
  end

  # Represents an endpoint configuration.
  class EndpointConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the ACM certificate.
    member certificate_arn : ::String, "certificateArn"

    # The domain name.
    member domain_name : ::String, "domainName"

    # **Required.**
    # The portal default domain name. This domain name is generated and
    # managed by API Gateway.
    member portal_default_domain_name : ::String, "portalDefaultDomainName", required: true

    # **Required.**
    # The portal domain hosted zone identifier.
    member portal_domain_hosted_zone_id : ::String, "portalDomainHostedZoneId", required: true

    define_shape_methods
  end

  # Represents the endpoint display content.
  class EndpointDisplayContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If your product REST endpoint contains no overrides, the none object
    # is returned.
    member none : AWS::ApiGatewayV2::None, "none"

    # The overrides for endpoint display content.
    member overrides : AWS::ApiGatewayV2::DisplayContentOverrides, "overrides"

    define_shape_methods
  end

  # The product REST endpoint page.
  class EndpointDisplayContentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The API documentation.
    member body : ::String, "body"

    # **Required.**
    # The URL to invoke your REST API.
    member endpoint : ::String, "endpoint", required: true

    # The operation name.
    member operation_name : ::String, "operationName"

    define_shape_methods
  end

  # Represents an endpoint type.
  ::AWS::Core.define_aws_enum(::AWS::ApiGatewayV2::EndpointType, EndpointType,
    {Regional, "REGIONAL", ""},
    {Edge, "EDGE", ""},
  )

  class ExportApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # The version of the API Gateway export algorithm. API Gateway uses the
    # latest version by default. Currently, the only supported version is
    # 1.0.
    member export_version : ::String, "ExportVersion", ignore_serialize: true, http: {location: :query, wire: "exportVersion"}

    # Specifies whether to include [API Gateway
    # extensions](https://docs.aws.amazon.com//apigateway/latest/developerguide/api-gateway-swagger-extensions.html)
    # in the exported API definition. API Gateway extensions are included by
    # default.
    member include_extensions : ::Bool, "IncludeExtensions", ignore_serialize: true, http: {location: :query, wire: "includeExtensions"}

    # **Required.**
    # The output type of the exported definition file. Valid values are JSON
    # and YAML.
    member output_type : ::String, "OutputType", ignore_serialize: true, required: true, http: {location: :query, wire: "outputType"}

    # **Required.**
    # The version of the API specification to use. OAS30, for OpenAPI 3.0,
    # is the only supported value.
    member specification : ::String, "Specification", ignore_serialize: true, required: true, http: {location: :label, wire: "Specification"}

    # The name of the API stage to export. If you don't specify this
    # property, a representation of the latest API configuration is
    # exported.
    member stage_name : ::String, "StageName", ignore_serialize: true, http: {location: :query, wire: "stageName"}

    define_shape_methods
  end

  class ExportApiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member body : ::Bytes, "body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    define_shape_methods
  end

  class GetApiMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API mapping identifier.
    member api_mapping_id : ::String, "ApiMappingId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiMappingId"}

    # **Required.**
    # The domain name.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  class GetApiMappingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The API identifier.
    member api_id : ::String, "apiId"

    # The API mapping identifier.
    member api_mapping_id : ::String, "apiMappingId"

    # The API mapping key.
    member api_mapping_key : ::String, "apiMappingKey"

    # The API stage.
    member stage : ::String, "stage"

    define_shape_methods
  end

  class GetApiMappingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain name.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The maximum number of elements to be returned for this resource.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetApiMappingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The elements from this collection.
    member items : ::Array(AWS::ApiGatewayV2::ApiMapping), "items"

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    define_shape_methods
  end

  class GetApiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URI of the API, of the form
    # {api-id}.execute-api.{region}.amazonaws.com. The stage name is
    # typically appended to this URI to form a complete path to a deployed
    # API stage.
    member api_endpoint : ::String, "apiEndpoint"

    # Specifies whether an API is managed by API Gateway. You can't update
    # or delete a managed API by using API Gateway. A managed API can be
    # deleted only through the tooling or service that created it.
    member api_gateway_managed : ::Bool, "apiGatewayManaged"

    # The API ID.
    member api_id : ::String, "apiId"

    # An API key selection expression. Supported only for WebSocket APIs.
    # See [API Key Selection
    # Expressions](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-api-selection-expressions.html#apigateway-websocket-api-apikey-selection-expressions).
    member api_key_selection_expression : ::String, "apiKeySelectionExpression"

    # A CORS configuration. Supported only for HTTP APIs.
    member cors_configuration : AWS::ApiGatewayV2::Cors, "corsConfiguration"

    # The timestamp when the API was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter

    # The description of the API.
    member description : ::String, "description"

    # Avoid validating models when creating a deployment. Supported only for
    # WebSocket APIs.
    member disable_schema_validation : ::Bool, "disableSchemaValidation"

    # Specifies whether clients can invoke your API by using the default
    # execute-api endpoint. By default, clients can invoke your API with the
    # default https://{api_id}.execute-api.{region}.amazonaws.com endpoint.
    # To require that clients use a custom domain name to invoke your API,
    # disable the default endpoint.
    member disable_execute_api_endpoint : ::Bool, "disableExecuteApiEndpoint"

    # The validation information during API import. This may include
    # particular properties of your OpenAPI definition which are ignored
    # during import. Supported only for HTTP APIs.
    member import_info : ::Array(::String), "importInfo"

    # The IP address types that can invoke the API.
    member ip_address_type : (AWS::ApiGatewayV2::IpAddressType | ::String), "ipAddressType", converter: AWS::ApiGatewayV2::Converters::IpAddressType

    # The name of the API.
    member name : ::String, "name"

    # The API protocol.
    member protocol_type : (AWS::ApiGatewayV2::ProtocolType | ::String), "protocolType", converter: AWS::ApiGatewayV2::Converters::ProtocolType

    # The route selection expression for the API. For HTTP APIs, the
    # routeSelectionExpression must be ${request.method} ${request.path}. If
    # not provided, this will be the default for HTTP APIs. This property is
    # required for WebSocket APIs.
    member route_selection_expression : ::String, "routeSelectionExpression"

    # A collection of tags associated with the API.
    member tags : ::Hash(::String, ::String), "tags"

    # A version identifier for the API.
    member version : ::String, "version"

    # The warning messages reported when failonwarnings is turned on during
    # API import.
    member warnings : ::Array(::String), "warnings"

    define_shape_methods
  end

  class GetApisRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of elements to be returned for this resource.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetApisResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The elements from this collection.
    member items : ::Array(AWS::ApiGatewayV2::Api), "items"

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetAuthorizerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # **Required.**
    # The authorizer identifier.
    member authorizer_id : ::String, "AuthorizerId", ignore_serialize: true, required: true, http: {location: :label, wire: "AuthorizerId"}

    define_shape_methods
  end

  class GetAuthorizerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the required credentials as an IAM role for API Gateway to
    # invoke the authorizer. To specify an IAM role for API Gateway to
    # assume, use the role's Amazon Resource Name (ARN). To use
    # resource-based permissions on the Lambda function, don't specify this
    # parameter. Supported only for REQUEST authorizers.
    member authorizer_credentials_arn : ::String, "authorizerCredentialsArn"

    # The authorizer identifier.
    member authorizer_id : ::String, "authorizerId"

    # Specifies the format of the payload sent to an HTTP API Lambda
    # authorizer. Required for HTTP API Lambda authorizers. Supported values
    # are 1.0 and 2.0. To learn more, see [Working with AWS Lambda
    # authorizers for HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-lambda-authorizer.html).
    member authorizer_payload_format_version : ::String, "authorizerPayloadFormatVersion"

    # The time to live (TTL) for cached authorizer results, in seconds. If
    # it equals 0, authorization caching is disabled. If it is greater than
    # 0, API Gateway caches authorizer responses. The maximum value is 3600,
    # or 1 hour. Supported only for HTTP API Lambda authorizers.
    member authorizer_result_ttl_in_seconds : ::Int32, "authorizerResultTtlInSeconds"

    # The authorizer type. Specify REQUEST for a Lambda function using
    # incoming request parameters. Specify JWT to use JSON Web Tokens
    # (supported only for HTTP APIs).
    member authorizer_type : (AWS::ApiGatewayV2::AuthorizerType | ::String), "authorizerType", converter: AWS::ApiGatewayV2::Converters::AuthorizerType

    # The authorizer's Uniform Resource Identifier (URI). For REQUEST
    # authorizers, this must be a well-formed Lambda function URI, for
    # example,
    # arn:aws:apigateway:us-west-2:lambda:path/2015-03-31/functions/arn:aws:lambda:us-west-2:{account_id}:function:{lambda_function_name}/invocations.
    # In general, the URI has this form:
    # arn:aws:apigateway:{region}:lambda:path/{service_api} , where {region}
    # is the same as the region hosting the Lambda function, path indicates
    # that the remaining substring in the URI should be treated as the path
    # to the resource, including the initial /. For Lambda functions, this
    # is usually of the form
    # /2015-03-31/functions/[FunctionARN]/invocations. Supported only for
    # REQUEST authorizers.
    member authorizer_uri : ::String, "authorizerUri"

    # Specifies whether a Lambda authorizer returns a response in a simple
    # format. If enabled, the Lambda authorizer can return a boolean value
    # instead of an IAM policy. Supported only for HTTP APIs. To learn more,
    # see [Working with AWS Lambda authorizers for HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-lambda-authorizer.html)
    member enable_simple_responses : ::Bool, "enableSimpleResponses"

    # The identity source for which authorization is requested.
    #
    # For a REQUEST authorizer, this is optional. The value is a set of one
    # or more mapping expressions of the specified request parameters. The
    # identity source can be headers, query string parameters, stage
    # variables, and context parameters. For example, if an Auth header and
    # a Name query string parameter are defined as identity sources, this
    # value is route.request.header.Auth, route.request.querystring.Name for
    # WebSocket APIs. For HTTP APIs, use selection expressions prefixed with
    # $, for example, $request.header.Auth, $request.querystring.Name. These
    # parameters are used to perform runtime validation for Lambda-based
    # authorizers by verifying all of the identity-related request
    # parameters are present in the request, not null, and non-empty. Only
    # when this is true does the authorizer invoke the authorizer Lambda
    # function. Otherwise, it returns a 401 Unauthorized response without
    # calling the Lambda function. For HTTP APIs, identity sources are also
    # used as the cache key when caching is enabled. To learn more, see
    # [Working with AWS Lambda authorizers for HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-lambda-authorizer.html).
    #
    # For JWT, a single entry that specifies where to extract the JSON Web
    # Token (JWT) from inbound requests. Currently only header-based and
    # query parameter-based selections are supported, for example
    # $request.header.Authorization.
    member identity_source : ::Array(::String), "identitySource"

    # The validation expression does not apply to the REQUEST authorizer.
    member identity_validation_expression : ::String, "identityValidationExpression"

    # Represents the configuration of a JWT authorizer. Required for the JWT
    # authorizer type. Supported only for HTTP APIs.
    member jwt_configuration : AWS::ApiGatewayV2::JWTConfiguration, "jwtConfiguration"

    # The name of the authorizer.
    member name : ::String, "name"

    define_shape_methods
  end

  class GetAuthorizersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # The maximum number of elements to be returned for this resource.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetAuthorizersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The elements from this collection.
    member items : ::Array(AWS::ApiGatewayV2::Authorizer), "items"

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # **Required.**
    # The deployment ID.
    member deployment_id : ::String, "DeploymentId", ignore_serialize: true, required: true, http: {location: :label, wire: "DeploymentId"}

    define_shape_methods
  end

  class GetDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether a deployment was automatically released.
    member auto_deployed : ::Bool, "autoDeployed"

    # The date and time when the Deployment resource was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter

    # The identifier for the deployment.
    member deployment_id : ::String, "deploymentId"

    # The status of the deployment: PENDING, FAILED, or SUCCEEDED.
    member deployment_status : (AWS::ApiGatewayV2::DeploymentStatus | ::String), "deploymentStatus", converter: AWS::ApiGatewayV2::Converters::DeploymentStatus

    # May contain additional feedback on the status of an API deployment.
    member deployment_status_message : ::String, "deploymentStatusMessage"

    # The description for the deployment.
    member description : ::String, "description"

    define_shape_methods
  end

  class GetDeploymentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # The maximum number of elements to be returned for this resource.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetDeploymentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The elements from this collection.
    member items : ::Array(AWS::ApiGatewayV2::Deployment), "items"

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetDomainNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain name.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  class GetDomainNameResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The API mapping selection expression.
    member api_mapping_selection_expression : ::String, "apiMappingSelectionExpression"

    # The name of the DomainName resource.
    member domain_name : ::String, "domainName"

    # The ARN of the DomainName resource.
    member domain_name_arn : ::String, "domainNameArn"

    # The domain name configurations.
    member domain_name_configurations : ::Array(AWS::ApiGatewayV2::DomainNameConfiguration), "domainNameConfigurations"

    # The mutual TLS authentication configuration for a custom domain name.
    member mutual_tls_authentication : AWS::ApiGatewayV2::MutualTlsAuthentication, "mutualTlsAuthentication"

    # The routing mode.
    member routing_mode : (AWS::ApiGatewayV2::RoutingMode | ::String), "routingMode", converter: AWS::ApiGatewayV2::Converters::RoutingMode

    # The collection of tags associated with a domain name.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetDomainNamesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of elements to be returned for this resource.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetDomainNamesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The elements from this collection.
    member items : ::Array(AWS::ApiGatewayV2::DomainName), "items"

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # **Required.**
    # The integration ID.
    member integration_id : ::String, "IntegrationId", ignore_serialize: true, required: true, http: {location: :label, wire: "IntegrationId"}

    define_shape_methods
  end

  class GetIntegrationResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # **Required.**
    # The integration ID.
    member integration_id : ::String, "IntegrationId", ignore_serialize: true, required: true, http: {location: :label, wire: "IntegrationId"}

    # **Required.**
    # The integration response ID.
    member integration_response_id : ::String, "IntegrationResponseId", ignore_serialize: true, required: true, http: {location: :label, wire: "IntegrationResponseId"}

    define_shape_methods
  end

  class GetIntegrationResponseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Supported only for WebSocket APIs. Specifies how to handle response
    # payload content type conversions. Supported values are
    # CONVERT_TO_BINARY and CONVERT_TO_TEXT, with the following behaviors:
    #
    # CONVERT_TO_BINARY: Converts a response payload from a Base64-encoded
    # string to the corresponding binary blob.
    #
    # CONVERT_TO_TEXT: Converts a response payload from a binary blob to a
    # Base64-encoded string.
    #
    # If this property is not defined, the response payload will be passed
    # through from the integration response to the route response or method
    # response without modification.
    member content_handling_strategy : (AWS::ApiGatewayV2::ContentHandlingStrategy | ::String), "contentHandlingStrategy", converter: AWS::ApiGatewayV2::Converters::ContentHandlingStrategy

    # The integration response ID.
    member integration_response_id : ::String, "integrationResponseId"

    # The integration response key.
    member integration_response_key : ::String, "integrationResponseKey"

    # A key-value map specifying response parameters that are passed to the
    # method response from the backend. The key is a method response header
    # parameter name and the mapped value is an integration response header
    # value, a static value enclosed within a pair of single quotes, or a
    # JSON expression from the integration response body. The mapping key
    # must match the pattern of method.response.header.{name}, where name is
    # a valid and unique header name. The mapped non-static value must match
    # the pattern of integration.response.header.{name} or
    # integration.response.body.{JSON-expression}, where name is a valid and
    # unique response header name and JSON-expression is a valid JSON
    # expression without the $ prefix.
    member response_parameters : ::Hash(::String, ::String), "responseParameters"

    # The collection of response templates for the integration response as a
    # string-to-string map of key-value pairs. Response templates are
    # represented as a key/value map, with a content-type as the key and a
    # template as the value.
    member response_templates : ::Hash(::String, ::String), "responseTemplates"

    # The template selection expressions for the integration response.
    member template_selection_expression : ::String, "templateSelectionExpression"

    define_shape_methods
  end

  class GetIntegrationResponsesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # **Required.**
    # The integration ID.
    member integration_id : ::String, "IntegrationId", ignore_serialize: true, required: true, http: {location: :label, wire: "IntegrationId"}

    # The maximum number of elements to be returned for this resource.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetIntegrationResponsesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The elements from this collection.
    member items : ::Array(AWS::ApiGatewayV2::IntegrationResponse), "items"

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether an integration is managed by API Gateway. If you
    # created an API using using quick create, the resulting integration is
    # managed by API Gateway. You can update a managed integration, but you
    # can't delete it.
    member api_gateway_managed : ::Bool, "apiGatewayManaged"

    # The ID of the VPC link for a private integration. Supported only for
    # HTTP APIs.
    member connection_id : ::String, "connectionId"

    # The type of the network connection to the integration endpoint.
    # Specify INTERNET for connections through the public routable internet
    # or VPC_LINK for private connections between API Gateway and resources
    # in a VPC. The default value is INTERNET.
    member connection_type : (AWS::ApiGatewayV2::ConnectionType | ::String), "connectionType", converter: AWS::ApiGatewayV2::Converters::ConnectionType

    # Supported only for WebSocket APIs. Specifies how to handle response
    # payload content type conversions. Supported values are
    # CONVERT_TO_BINARY and CONVERT_TO_TEXT, with the following behaviors:
    #
    # CONVERT_TO_BINARY: Converts a response payload from a Base64-encoded
    # string to the corresponding binary blob.
    #
    # CONVERT_TO_TEXT: Converts a response payload from a binary blob to a
    # Base64-encoded string.
    #
    # If this property is not defined, the response payload will be passed
    # through from the integration response to the route response or method
    # response without modification.
    member content_handling_strategy : (AWS::ApiGatewayV2::ContentHandlingStrategy | ::String), "contentHandlingStrategy", converter: AWS::ApiGatewayV2::Converters::ContentHandlingStrategy

    # Specifies the credentials required for the integration, if any. For
    # AWS integrations, three options are available. To specify an IAM Role
    # for API Gateway to assume, use the role's Amazon Resource Name (ARN).
    # To require that the caller's identity be passed through from the
    # request, specify the string arn:aws:iam::*:user/*. To use
    # resource-based permissions on supported AWS services, specify null.
    member credentials_arn : ::String, "credentialsArn"

    # Represents the description of an integration.
    member description : ::String, "description"

    # Represents the identifier of an integration.
    member integration_id : ::String, "integrationId"

    # Specifies the integration's HTTP method type.
    member integration_method : ::String, "integrationMethod"

    # The integration response selection expression for the integration.
    # Supported only for WebSocket APIs. See [Integration Response Selection
    # Expressions](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-api-selection-expressions.html#apigateway-websocket-api-integration-response-selection-expressions).
    member integration_response_selection_expression : ::String, "integrationResponseSelectionExpression"

    # Supported only for HTTP API AWS_PROXY integrations. Specifies the AWS
    # service action to invoke. To learn more, see [Integration subtype
    # reference](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-develop-integrations-aws-services-reference.html).
    member integration_subtype : ::String, "integrationSubtype"

    # The integration type of an integration. One of the following:
    #
    # AWS: for integrating the route or method request with an AWS service
    # action, including the Lambda function-invoking action. With the Lambda
    # function-invoking action, this is referred to as the Lambda custom
    # integration. With any other AWS service action, this is known as AWS
    # integration. Supported only for WebSocket APIs.
    #
    # AWS_PROXY: for integrating the route or method request with a Lambda
    # function or other AWS service action. This integration is also
    # referred to as a Lambda proxy integration.
    #
    # HTTP: for integrating the route or method request with an HTTP
    # endpoint. This integration is also referred to as the HTTP custom
    # integration. Supported only for WebSocket APIs.
    #
    # HTTP_PROXY: for integrating the route or method request with an HTTP
    # endpoint, with the client request passed through as-is. This is also
    # referred to as HTTP proxy integration.
    #
    # MOCK: for integrating the route or method request with API Gateway as
    # a "loopback" endpoint without invoking any backend. Supported only for
    # WebSocket APIs.
    member integration_type : (AWS::ApiGatewayV2::IntegrationType | ::String), "integrationType", converter: AWS::ApiGatewayV2::Converters::IntegrationType

    # For a Lambda integration, specify the URI of a Lambda function.
    #
    # For an HTTP integration, specify a fully-qualified URL.
    #
    # For an HTTP API private integration, specify the ARN of an Application
    # Load Balancer listener, Network Load Balancer listener, or AWS Cloud
    # Map service. If you specify the ARN of an AWS Cloud Map service, API
    # Gateway uses DiscoverInstances to identify resources. You can use
    # query parameters to target specific resources. To learn more, see
    # [DiscoverInstances](https://docs.aws.amazon.com/cloud-map/latest/api/API_DiscoverInstances.html).
    # For private integrations, all resources must be owned by the same AWS
    # account.
    member integration_uri : ::String, "integrationUri"

    # Specifies the pass-through behavior for incoming requests based on the
    # Content-Type header in the request, and the available mapping
    # templates specified as the requestTemplates property on the
    # Integration resource. There are three valid values: WHEN_NO_MATCH,
    # WHEN_NO_TEMPLATES, and NEVER. Supported only for WebSocket APIs.
    #
    # WHEN_NO_MATCH passes the request body for unmapped content types
    # through to the integration backend without transformation.
    #
    # NEVER rejects unmapped content types with an HTTP 415 Unsupported
    # Media Type response.
    #
    # WHEN_NO_TEMPLATES allows pass-through when the integration has no
    # content types mapped to templates. However, if there is at least one
    # content type defined, unmapped content types will be rejected with the
    # same HTTP 415 Unsupported Media Type response.
    member passthrough_behavior : (AWS::ApiGatewayV2::PassthroughBehavior | ::String), "passthroughBehavior", converter: AWS::ApiGatewayV2::Converters::PassthroughBehavior

    # Specifies the format of the payload sent to an integration. Required
    # for HTTP APIs. Supported values for Lambda proxy integrations are 1.0
    # and 2.0. For all other integrations, 1.0 is the only supported value.
    # To learn more, see [Working with AWS Lambda proxy integrations for
    # HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-develop-integrations-lambda.html).
    member payload_format_version : ::String, "payloadFormatVersion"

    # For WebSocket APIs, a key-value map specifying request parameters that
    # are passed from the method request to the backend. The key is an
    # integration request parameter name and the associated value is a
    # method request parameter value or static value that must be enclosed
    # within single quotes and pre-encoded as required by the backend. The
    # method request parameter value must match the pattern of
    # method.request.{location}.{name} , where {location} is querystring,
    # path, or header; and {name} must be a valid and unique method request
    # parameter name.
    #
    # For HTTP API integrations with a specified integrationSubtype, request
    # parameters are a key-value map specifying parameters that are passed
    # to AWS_PROXY integrations. You can provide static values, or map
    # request data, stage variables, or context variables that are evaluated
    # at runtime. To learn more, see [Working with AWS service integrations
    # for HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-develop-integrations-aws-services.html).
    #
    # For HTTP API integrations, without a specified integrationSubtype
    # request parameters are a key-value map specifying how to transform
    # HTTP requests before sending them to backend integrations. The key
    # should follow the pattern
    # <action>:<header|querystring|path>.<location>. The action can be
    # append, overwrite or remove. For values, you can provide static
    # values, or map request data, stage variables, or context variables
    # that are evaluated at runtime. To learn more, see [Transforming API
    # requests and
    # responses](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-parameter-mapping.html).
    member request_parameters : ::Hash(::String, ::String), "requestParameters"

    # Represents a map of Velocity templates that are applied on the request
    # payload based on the value of the Content-Type header sent by the
    # client. The content type value is the key in this map, and the
    # template (as a String) is the value. Supported only for WebSocket
    # APIs.
    member request_templates : ::Hash(::String, ::String), "requestTemplates"

    # Supported only for HTTP APIs. You use response parameters to transform
    # the HTTP response from a backend integration before returning the
    # response to clients. Specify a key-value map from a selection key to
    # response parameters. The selection key must be a valid HTTP status
    # code within the range of 200-599. Response parameters are a key-value
    # map. The key must match pattern <action>:<header>.<location> or
    # overwrite.statuscode. The action can be append, overwrite or remove.
    # The value can be a static value, or map to response data, stage
    # variables, or context variables that are evaluated at runtime. To
    # learn more, see [Transforming API requests and
    # responses](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-parameter-mapping.html).
    member response_parameters : ::Hash(::String, ::Hash(::String, ::String)), "responseParameters"

    # The template selection expression for the integration. Supported only
    # for WebSocket APIs.
    member template_selection_expression : ::String, "templateSelectionExpression"

    # Custom timeout between 50 and 29,000 milliseconds for WebSocket APIs
    # and between 50 and 30,000 milliseconds for HTTP APIs. The default
    # timeout is 29 seconds for WebSocket APIs and 30 seconds for HTTP APIs.
    member timeout_in_millis : ::Int32, "timeoutInMillis"

    # The TLS configuration for a private integration. If you specify a TLS
    # configuration, private integration traffic uses the HTTPS protocol.
    # Supported only for HTTP APIs.
    member tls_config : AWS::ApiGatewayV2::TlsConfig, "tlsConfig"

    define_shape_methods
  end

  class GetIntegrationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # The maximum number of elements to be returned for this resource.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetIntegrationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The elements from this collection.
    member items : ::Array(AWS::ApiGatewayV2::Integration), "items"

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # **Required.**
    # The model ID.
    member model_id : ::String, "ModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "ModelId"}

    define_shape_methods
  end

  class GetModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content-type for the model, for example, "application/json".
    member content_type : ::String, "contentType"

    # The description of the model.
    member description : ::String, "description"

    # The model identifier.
    member model_id : ::String, "modelId"

    # The name of the model. Must be alphanumeric.
    member name : ::String, "name"

    # The schema for the model. For application/json models, this should be
    # JSON schema draft 4 model.
    member schema : ::String, "schema"

    define_shape_methods
  end

  class GetModelTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # **Required.**
    # The model ID.
    member model_id : ::String, "ModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "ModelId"}

    define_shape_methods
  end

  class GetModelTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The template value.
    member value : ::String, "value"

    define_shape_methods
  end

  class GetModelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # The maximum number of elements to be returned for this resource.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetModelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The elements from this collection.
    member items : ::Array(AWS::ApiGatewayV2::Model), "items"

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetPortalProductRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The portal product identifier.
    member portal_product_id : ::String, "PortalProductId", ignore_serialize: true, required: true, http: {location: :label, wire: "PortalProductId"}

    # The account ID of the resource owner of the portal product.
    member resource_owner_account_id : ::String, "ResourceOwnerAccountId", ignore_serialize: true, http: {location: :query, wire: "resourceOwnerAccountId"}

    define_shape_methods
  end

  class GetPortalProductResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of a portal product.
    member description : ::String, "description"

    # The display name.
    member display_name : ::String, "displayName"

    # The display order.
    member display_order : AWS::ApiGatewayV2::DisplayOrder, "displayOrder"

    # The timestamp when the portal product was last modified.
    member last_modified : ::Time, "lastModified", converter: AWS::JSON::DateTimeStringConverter

    # The ARN of the portal product.
    member portal_product_arn : ::String, "portalProductArn"

    # The portal product identifier.
    member portal_product_id : ::String, "portalProductId"

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetPortalProductSharingPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The portal product identifier.
    member portal_product_id : ::String, "PortalProductId", ignore_serialize: true, required: true, http: {location: :label, wire: "PortalProductId"}

    define_shape_methods
  end

  class GetPortalProductSharingPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The product sharing policy.
    member policy_document : ::String, "policyDocument"

    # The portal product identifier.
    member portal_product_id : ::String, "portalProductId"

    define_shape_methods
  end

  class GetPortalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The portal identifier.
    member portal_id : ::String, "PortalId", ignore_serialize: true, required: true, http: {location: :label, wire: "PortalId"}

    define_shape_methods
  end

  class GetPortalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The authorization for the portal.
    member authorization : AWS::ApiGatewayV2::Authorization, "authorization"

    # The endpoint configuration.
    member endpoint_configuration : AWS::ApiGatewayV2::EndpointConfigurationResponse, "endpointConfiguration"

    # The ARNs of the portal products included in the portal.
    member included_portal_product_arns : ::Array(::String), "includedPortalProductArns"

    # The timestamp when the portal was last modified.
    member last_modified : ::Time, "lastModified", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the portal was last published.
    member last_published : ::Time, "lastPublished", converter: AWS::JSON::DateTimeStringConverter

    # The publish description used when the portal was last published.
    member last_published_description : ::String, "lastPublishedDescription"

    # The ARN of the portal.
    member portal_arn : ::String, "portalArn"

    # Contains the content that is visible to portal consumers including the
    # themes, display names, and description.
    member portal_content : AWS::ApiGatewayV2::PortalContent, "portalContent"

    # The portal identifier.
    member portal_id : ::String, "portalId"

    # Represents the preview endpoint and the any possible error messages
    # during preview generation.
    member preview : AWS::ApiGatewayV2::Preview, "preview"

    # The publish status of a portal.
    member publish_status : (AWS::ApiGatewayV2::PublishStatus | ::String), "publishStatus", converter: AWS::ApiGatewayV2::Converters::PublishStatus

    # The CloudWatch RUM app monitor name.
    member rum_app_monitor_name : ::String, "rumAppMonitorName"

    # The status exception information.
    member status_exception : AWS::ApiGatewayV2::StatusException, "statusException"

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetProductPageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The portal product identifier.
    member portal_product_id : ::String, "PortalProductId", ignore_serialize: true, required: true, http: {location: :label, wire: "PortalProductId"}

    # **Required.**
    # The portal product identifier.
    member product_page_id : ::String, "ProductPageId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProductPageId"}

    # The account ID of the resource owner of the portal product.
    member resource_owner_account_id : ::String, "ResourceOwnerAccountId", ignore_serialize: true, http: {location: :query, wire: "resourceOwnerAccountId"}

    define_shape_methods
  end

  class GetProductPageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content of the product page.
    member display_content : AWS::ApiGatewayV2::DisplayContent, "displayContent"

    # The timestamp when the product page was last modified.
    member last_modified : ::Time, "lastModified", converter: AWS::JSON::DateTimeStringConverter

    # The ARN of the product page.
    member product_page_arn : ::String, "productPageArn"

    # The product page identifier.
    member product_page_id : ::String, "productPageId"

    define_shape_methods
  end

  class GetProductRestEndpointPageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The query parameter to include raw display content.
    member include_raw_display_content : ::String, "IncludeRawDisplayContent", ignore_serialize: true, http: {location: :query, wire: "includeRawDisplayContent"}

    # **Required.**
    # The portal product identifier.
    member portal_product_id : ::String, "PortalProductId", ignore_serialize: true, required: true, http: {location: :label, wire: "PortalProductId"}

    # **Required.**
    # The product REST endpoint identifier.
    member product_rest_endpoint_page_id : ::String, "ProductRestEndpointPageId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProductRestEndpointPageId"}

    # The account ID of the resource owner of the portal product.
    member resource_owner_account_id : ::String, "ResourceOwnerAccountId", ignore_serialize: true, http: {location: :query, wire: "resourceOwnerAccountId"}

    define_shape_methods
  end

  class GetProductRestEndpointPageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content of the product REST endpoint page.
    member display_content : AWS::ApiGatewayV2::EndpointDisplayContentResponse, "displayContent"

    # The timestamp when the product REST endpoint page was last modified.
    member last_modified : ::Time, "lastModified", converter: AWS::JSON::DateTimeStringConverter

    # The ARN of the product REST endpoint page.
    member product_rest_endpoint_page_arn : ::String, "productRestEndpointPageArn"

    # The product REST endpoint page identifier.
    member product_rest_endpoint_page_id : ::String, "productRestEndpointPageId"

    # The raw display content of the product REST endpoint page.
    member raw_display_content : ::String, "rawDisplayContent"

    # The REST endpoint identifier.
    member rest_endpoint_identifier : AWS::ApiGatewayV2::RestEndpointIdentifier, "restEndpointIdentifier"

    # The status of the product REST endpoint page.
    member status : (AWS::ApiGatewayV2::Status | ::String), "status", converter: AWS::ApiGatewayV2::Converters::Status

    # The status exception information.
    member status_exception : AWS::ApiGatewayV2::StatusException, "statusException"

    # The try it state.
    member try_it_state : (AWS::ApiGatewayV2::TryItState | ::String), "tryItState", converter: AWS::ApiGatewayV2::Converters::TryItState

    define_shape_methods
  end

  class GetRouteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # **Required.**
    # The route ID.
    member route_id : ::String, "RouteId", ignore_serialize: true, required: true, http: {location: :label, wire: "RouteId"}

    define_shape_methods
  end

  class GetRouteResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # **Required.**
    # The route ID.
    member route_id : ::String, "RouteId", ignore_serialize: true, required: true, http: {location: :label, wire: "RouteId"}

    # **Required.**
    # The route response ID.
    member route_response_id : ::String, "RouteResponseId", ignore_serialize: true, required: true, http: {location: :label, wire: "RouteResponseId"}

    define_shape_methods
  end

  class GetRouteResponseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Represents the model selection expression of a route response.
    # Supported only for WebSocket APIs.
    member model_selection_expression : ::String, "modelSelectionExpression"

    # Represents the response models of a route response.
    member response_models : ::Hash(::String, ::String), "responseModels"

    # Represents the response parameters of a route response.
    member response_parameters : ::Hash(::String, AWS::ApiGatewayV2::ParameterConstraints), "responseParameters"

    # Represents the identifier of a route response.
    member route_response_id : ::String, "routeResponseId"

    # Represents the route response key of a route response.
    member route_response_key : ::String, "routeResponseKey"

    define_shape_methods
  end

  class GetRouteResponsesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # The maximum number of elements to be returned for this resource.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # The route ID.
    member route_id : ::String, "RouteId", ignore_serialize: true, required: true, http: {location: :label, wire: "RouteId"}

    define_shape_methods
  end

  class GetRouteResponsesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The elements from this collection.
    member items : ::Array(AWS::ApiGatewayV2::RouteResponse), "items"

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetRouteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether a route is managed by API Gateway. If you created an
    # API using quick create, the $default route is managed by API Gateway.
    # You can't modify the $default route key.
    member api_gateway_managed : ::Bool, "apiGatewayManaged"

    # Specifies whether an API key is required for this route. Supported
    # only for WebSocket APIs.
    member api_key_required : ::Bool, "apiKeyRequired"

    # A list of authorization scopes configured on a route. The scopes are
    # used with a JWT authorizer to authorize the method invocation. The
    # authorization works by matching the route scopes against the scopes
    # parsed from the access token in the incoming request. The method
    # invocation is authorized if any route scope matches a claimed scope in
    # the access token. Otherwise, the invocation is not authorized. When
    # the route scope is configured, the client must provide an access token
    # instead of an identity token for authorization purposes.
    member authorization_scopes : ::Array(::String), "authorizationScopes"

    # The authorization type for the route. For WebSocket APIs, valid values
    # are NONE for open access, AWS_IAM for using AWS IAM permissions, and
    # CUSTOM for using a Lambda authorizer For HTTP APIs, valid values are
    # NONE for open access, JWT for using JSON Web Tokens, AWS_IAM for using
    # AWS IAM permissions, and CUSTOM for using a Lambda authorizer.
    member authorization_type : (AWS::ApiGatewayV2::AuthorizationType | ::String), "authorizationType", converter: AWS::ApiGatewayV2::Converters::AuthorizationType

    # The identifier of the Authorizer resource to be associated with this
    # route. The authorizer identifier is generated by API Gateway when you
    # created the authorizer.
    member authorizer_id : ::String, "authorizerId"

    # The model selection expression for the route. Supported only for
    # WebSocket APIs.
    member model_selection_expression : ::String, "modelSelectionExpression"

    # The operation name for the route.
    member operation_name : ::String, "operationName"

    # The request models for the route. Supported only for WebSocket APIs.
    member request_models : ::Hash(::String, ::String), "requestModels"

    # The request parameters for the route. Supported only for WebSocket
    # APIs.
    member request_parameters : ::Hash(::String, AWS::ApiGatewayV2::ParameterConstraints), "requestParameters"

    # The route ID.
    member route_id : ::String, "routeId"

    # The route key for the route.
    member route_key : ::String, "routeKey"

    # The route response selection expression for the route. Supported only
    # for WebSocket APIs.
    member route_response_selection_expression : ::String, "routeResponseSelectionExpression"

    # The target for the route.
    member target : ::String, "target"

    define_shape_methods
  end

  class GetRoutesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # The maximum number of elements to be returned for this resource.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetRoutesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The elements from this collection.
    member items : ::Array(AWS::ApiGatewayV2::Route), "items"

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetRoutingRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain name.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The domain name ID.
    member domain_name_id : ::String, "DomainNameId", ignore_serialize: true, http: {location: :query, wire: "domainNameId"}

    # **Required.**
    # The routing rule ID.
    member routing_rule_id : ::String, "RoutingRuleId", ignore_serialize: true, required: true, http: {location: :label, wire: "RoutingRuleId"}

    define_shape_methods
  end

  class GetRoutingRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resulting action based on matching a routing rules condition. Only
    # InvokeApi is supported.
    member actions : ::Array(AWS::ApiGatewayV2::RoutingRuleAction), "actions"

    # The conditions of the routing rule.
    member conditions : ::Array(AWS::ApiGatewayV2::RoutingRuleCondition), "conditions"

    # The order in which API Gateway evaluates a rule. Priority is evaluated
    # from the lowest value to the highest value.
    member priority : ::Int32, "priority"

    # The routing rule ARN.
    member routing_rule_arn : ::String, "routingRuleArn"

    # The routing rule ID.
    member routing_rule_id : ::String, "routingRuleId"

    define_shape_methods
  end

  class GetStageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # **Required.**
    # The stage name. Stage names can only contain alphanumeric characters,
    # hyphens, and underscores. Maximum length is 128 characters.
    member stage_name : ::String, "StageName", ignore_serialize: true, required: true, http: {location: :label, wire: "StageName"}

    define_shape_methods
  end

  class GetStageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Settings for logging access in this stage.
    member access_log_settings : AWS::ApiGatewayV2::AccessLogSettings, "accessLogSettings"

    # Specifies whether a stage is managed by API Gateway. If you created an
    # API using quick create, the $default stage is managed by API Gateway.
    # You can't modify the $default stage.
    member api_gateway_managed : ::Bool, "apiGatewayManaged"

    # Specifies whether updates to an API automatically trigger a new
    # deployment. The default value is false.
    member auto_deploy : ::Bool, "autoDeploy"

    # The identifier of a client certificate for a Stage. Supported only for
    # WebSocket APIs.
    member client_certificate_id : ::String, "clientCertificateId"

    # The timestamp when the stage was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter

    # Default route settings for the stage.
    member default_route_settings : AWS::ApiGatewayV2::RouteSettings, "defaultRouteSettings"

    # The identifier of the Deployment that the Stage is associated with.
    # Can't be updated if autoDeploy is enabled.
    member deployment_id : ::String, "deploymentId"

    # The description of the stage.
    member description : ::String, "description"

    # Describes the status of the last deployment of a stage. Supported only
    # for stages with autoDeploy enabled.
    member last_deployment_status_message : ::String, "lastDeploymentStatusMessage"

    # The timestamp when the stage was last updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::DateTimeStringConverter

    # Route settings for the stage, by routeKey.
    member route_settings : ::Hash(::String, AWS::ApiGatewayV2::RouteSettings), "routeSettings"

    # The name of the stage.
    member stage_name : ::String, "stageName"

    # A map that defines the stage variables for a stage resource. Variable
    # names can have alphanumeric and underscore characters, and the values
    # must match [A-Za-z0-9-._~:/?#&=,]+.
    member stage_variables : ::Hash(::String, ::String), "stageVariables"

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetStagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # The maximum number of elements to be returned for this resource.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetStagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The elements from this collection.
    member items : ::Array(AWS::ApiGatewayV2::Stage), "items"

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource ARN for the tag.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class GetTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetVpcLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the VPC link.
    member vpc_link_id : ::String, "VpcLinkId", ignore_serialize: true, required: true, http: {location: :label, wire: "VpcLinkId"}

    define_shape_methods
  end

  class GetVpcLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp when the VPC link was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter

    # The name of the VPC link.
    member name : ::String, "name"

    # A list of security group IDs for the VPC link.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # A list of subnet IDs to include in the VPC link.
    member subnet_ids : ::Array(::String), "subnetIds"

    # Tags for the VPC link.
    member tags : ::Hash(::String, ::String), "tags"

    # The ID of the VPC link.
    member vpc_link_id : ::String, "vpcLinkId"

    # The status of the VPC link.
    member vpc_link_status : (AWS::ApiGatewayV2::VpcLinkStatus | ::String), "vpcLinkStatus", converter: AWS::ApiGatewayV2::Converters::VpcLinkStatus

    # A message summarizing the cause of the status of the VPC link.
    member vpc_link_status_message : ::String, "vpcLinkStatusMessage"

    # The version of the VPC link.
    member vpc_link_version : (AWS::ApiGatewayV2::VpcLinkVersion | ::String), "vpcLinkVersion", converter: AWS::ApiGatewayV2::Converters::VpcLinkVersion

    define_shape_methods
  end

  class GetVpcLinksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of elements to be returned for this resource.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetVpcLinksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A collection of VPC links.
    member items : ::Array(AWS::ApiGatewayV2::VpcLink), "items"

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The identifier parts of a product REST endpoint.
  class IdentifierParts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The method of the product REST endpoint.
    member method : ::String, "method", required: true

    # **Required.**
    # The path of the product REST endpoint.
    member path : ::String, "path", required: true

    # **Required.**
    # The REST API ID of the product REST endpoint.
    member rest_api_id : ::String, "restApiId", required: true

    # **Required.**
    # The stage of the product REST endpoint.
    member stage : ::String, "stage", required: true

    define_shape_methods
  end

  class ImportApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies how to interpret the base path of the API during import.
    # Valid values are ignore, prepend, and split. The default value is
    # ignore. To learn more, see [Set the OpenAPI basePath
    # Property](https://docs.aws.amazon.com/apigateway/latest/developerguide/api-gateway-import-api-basePath.html).
    # Supported only for HTTP APIs.
    member basepath : ::String, "Basepath", ignore_serialize: true, http: {location: :query, wire: "basepath"}

    # **Required.**
    # The OpenAPI definition. Supported only for HTTP APIs.
    member body : ::String, "body", required: true

    # Specifies whether to rollback the API creation when a warning is
    # encountered. By default, API creation continues if a warning is
    # encountered.
    member fail_on_warnings : ::Bool, "FailOnWarnings", ignore_serialize: true, http: {location: :query, wire: "failOnWarnings"}

    define_shape_methods
  end

  class ImportApiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URI of the API, of the form
    # {api-id}.execute-api.{region}.amazonaws.com. The stage name is
    # typically appended to this URI to form a complete path to a deployed
    # API stage.
    member api_endpoint : ::String, "apiEndpoint"

    # Specifies whether an API is managed by API Gateway. You can't update
    # or delete a managed API by using API Gateway. A managed API can be
    # deleted only through the tooling or service that created it.
    member api_gateway_managed : ::Bool, "apiGatewayManaged"

    # The API ID.
    member api_id : ::String, "apiId"

    # An API key selection expression. Supported only for WebSocket APIs.
    # See [API Key Selection
    # Expressions](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-api-selection-expressions.html#apigateway-websocket-api-apikey-selection-expressions).
    member api_key_selection_expression : ::String, "apiKeySelectionExpression"

    # A CORS configuration. Supported only for HTTP APIs.
    member cors_configuration : AWS::ApiGatewayV2::Cors, "corsConfiguration"

    # The timestamp when the API was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter

    # The description of the API.
    member description : ::String, "description"

    # Avoid validating models when creating a deployment. Supported only for
    # WebSocket APIs.
    member disable_schema_validation : ::Bool, "disableSchemaValidation"

    # Specifies whether clients can invoke your API by using the default
    # execute-api endpoint. By default, clients can invoke your API with the
    # default https://{api_id}.execute-api.{region}.amazonaws.com endpoint.
    # To require that clients use a custom domain name to invoke your API,
    # disable the default endpoint.
    member disable_execute_api_endpoint : ::Bool, "disableExecuteApiEndpoint"

    # The validation information during API import. This may include
    # particular properties of your OpenAPI definition which are ignored
    # during import. Supported only for HTTP APIs.
    member import_info : ::Array(::String), "importInfo"

    # The IP address types that can invoke the API.
    member ip_address_type : (AWS::ApiGatewayV2::IpAddressType | ::String), "ipAddressType", converter: AWS::ApiGatewayV2::Converters::IpAddressType

    # The name of the API.
    member name : ::String, "name"

    # The API protocol.
    member protocol_type : (AWS::ApiGatewayV2::ProtocolType | ::String), "protocolType", converter: AWS::ApiGatewayV2::Converters::ProtocolType

    # The route selection expression for the API. For HTTP APIs, the
    # routeSelectionExpression must be ${request.method} ${request.path}. If
    # not provided, this will be the default for HTTP APIs. This property is
    # required for WebSocket APIs.
    member route_selection_expression : ::String, "routeSelectionExpression"

    # A collection of tags associated with the API.
    member tags : ::Hash(::String, ::String), "tags"

    # A version identifier for the API.
    member version : ::String, "version"

    # The warning messages reported when failonwarnings is turned on during
    # API import.
    member warnings : ::Array(::String), "warnings"

    define_shape_methods
  end

  # Represents an integration.
  class Integration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether an integration is managed by API Gateway. If you
    # created an API using using quick create, the resulting integration is
    # managed by API Gateway. You can update a managed integration, but you
    # can't delete it.
    member api_gateway_managed : ::Bool, "apiGatewayManaged"

    # The ID of the VPC link for a private integration. Supported only for
    # HTTP APIs.
    member connection_id : ::String, "connectionId"

    # The type of the network connection to the integration endpoint.
    # Specify INTERNET for connections through the public routable internet
    # or VPC_LINK for private connections between API Gateway and resources
    # in a VPC. The default value is INTERNET.
    member connection_type : (AWS::ApiGatewayV2::ConnectionType | ::String), "connectionType", converter: AWS::ApiGatewayV2::Converters::ConnectionType

    # Supported only for WebSocket APIs. Specifies how to handle response
    # payload content type conversions. Supported values are
    # CONVERT_TO_BINARY and CONVERT_TO_TEXT, with the following behaviors:
    #
    # CONVERT_TO_BINARY: Converts a response payload from a Base64-encoded
    # string to the corresponding binary blob.
    #
    # CONVERT_TO_TEXT: Converts a response payload from a binary blob to a
    # Base64-encoded string.
    #
    # If this property is not defined, the response payload will be passed
    # through from the integration response to the route response or method
    # response without modification.
    member content_handling_strategy : (AWS::ApiGatewayV2::ContentHandlingStrategy | ::String), "contentHandlingStrategy", converter: AWS::ApiGatewayV2::Converters::ContentHandlingStrategy

    # Specifies the credentials required for the integration, if any. For
    # AWS integrations, three options are available. To specify an IAM Role
    # for API Gateway to assume, use the role's Amazon Resource Name (ARN).
    # To require that the caller's identity be passed through from the
    # request, specify the string arn:aws:iam::*:user/*. To use
    # resource-based permissions on supported AWS services, specify null.
    member credentials_arn : ::String, "credentialsArn"

    # Represents the description of an integration.
    member description : ::String, "description"

    # Represents the identifier of an integration.
    member integration_id : ::String, "integrationId"

    # Specifies the integration's HTTP method type.
    member integration_method : ::String, "integrationMethod"

    # The integration response selection expression for the integration.
    # Supported only for WebSocket APIs. See [Integration Response Selection
    # Expressions](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-api-selection-expressions.html#apigateway-websocket-api-integration-response-selection-expressions).
    member integration_response_selection_expression : ::String, "integrationResponseSelectionExpression"

    # Supported only for HTTP API AWS_PROXY integrations. Specifies the AWS
    # service action to invoke. To learn more, see [Integration subtype
    # reference](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-develop-integrations-aws-services-reference.html).
    member integration_subtype : ::String, "integrationSubtype"

    # The integration type of an integration. One of the following:
    #
    # AWS: for integrating the route or method request with an AWS service
    # action, including the Lambda function-invoking action. With the Lambda
    # function-invoking action, this is referred to as the Lambda custom
    # integration. With any other AWS service action, this is known as AWS
    # integration. Supported only for WebSocket APIs.
    #
    # AWS_PROXY: for integrating the route or method request with a Lambda
    # function or other AWS service action. This integration is also
    # referred to as a Lambda proxy integration.
    #
    # HTTP: for integrating the route or method request with an HTTP
    # endpoint. This integration is also referred to as the HTTP custom
    # integration. Supported only for WebSocket APIs.
    #
    # HTTP_PROXY: for integrating the route or method request with an HTTP
    # endpoint, with the client request passed through as-is. This is also
    # referred to as HTTP proxy integration.
    #
    # MOCK: for integrating the route or method request with API Gateway as
    # a "loopback" endpoint without invoking any backend. Supported only for
    # WebSocket APIs.
    member integration_type : (AWS::ApiGatewayV2::IntegrationType | ::String), "integrationType", converter: AWS::ApiGatewayV2::Converters::IntegrationType

    # For a Lambda integration, specify the URI of a Lambda function.
    #
    # For an HTTP integration, specify a fully-qualified URL.
    #
    # For an HTTP API private integration, specify the ARN of an Application
    # Load Balancer listener, Network Load Balancer listener, or AWS Cloud
    # Map service. If you specify the ARN of an AWS Cloud Map service, API
    # Gateway uses DiscoverInstances to identify resources. You can use
    # query parameters to target specific resources. To learn more, see
    # [DiscoverInstances](https://docs.aws.amazon.com/cloud-map/latest/api/API_DiscoverInstances.html).
    # For private integrations, all resources must be owned by the same AWS
    # account.
    member integration_uri : ::String, "integrationUri"

    # Specifies the pass-through behavior for incoming requests based on the
    # Content-Type header in the request, and the available mapping
    # templates specified as the requestTemplates property on the
    # Integration resource. There are three valid values: WHEN_NO_MATCH,
    # WHEN_NO_TEMPLATES, and NEVER. Supported only for WebSocket APIs.
    #
    # WHEN_NO_MATCH passes the request body for unmapped content types
    # through to the integration backend without transformation.
    #
    # NEVER rejects unmapped content types with an HTTP 415 Unsupported
    # Media Type response.
    #
    # WHEN_NO_TEMPLATES allows pass-through when the integration has no
    # content types mapped to templates. However, if there is at least one
    # content type defined, unmapped content types will be rejected with the
    # same HTTP 415 Unsupported Media Type response.
    member passthrough_behavior : (AWS::ApiGatewayV2::PassthroughBehavior | ::String), "passthroughBehavior", converter: AWS::ApiGatewayV2::Converters::PassthroughBehavior

    # Specifies the format of the payload sent to an integration. Required
    # for HTTP APIs. Supported values for Lambda proxy integrations are 1.0
    # and 2.0. For all other integrations, 1.0 is the only supported value.
    # To learn more, see [Working with AWS Lambda proxy integrations for
    # HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-develop-integrations-lambda.html).
    member payload_format_version : ::String, "payloadFormatVersion"

    # For WebSocket APIs, a key-value map specifying request parameters that
    # are passed from the method request to the backend. The key is an
    # integration request parameter name and the associated value is a
    # method request parameter value or static value that must be enclosed
    # within single quotes and pre-encoded as required by the backend. The
    # method request parameter value must match the pattern of
    # method.request.{location}.{name} , where {location} is querystring,
    # path, or header; and {name} must be a valid and unique method request
    # parameter name.
    #
    # For HTTP API integrations with a specified integrationSubtype, request
    # parameters are a key-value map specifying parameters that are passed
    # to AWS_PROXY integrations. You can provide static values, or map
    # request data, stage variables, or context variables that are evaluated
    # at runtime. To learn more, see [Working with AWS service integrations
    # for HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-develop-integrations-aws-services.html).
    #
    # For HTTP API integrations, without a specified integrationSubtype
    # request parameters are a key-value map specifying how to transform
    # HTTP requests before sending them to backend integrations. The key
    # should follow the pattern
    # <action>:<header|querystring|path>.<location>. The action can be
    # append, overwrite or remove. For values, you can provide static
    # values, or map request data, stage variables, or context variables
    # that are evaluated at runtime. To learn more, see [Transforming API
    # requests and
    # responses](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-parameter-mapping.html).
    member request_parameters : ::Hash(::String, ::String), "requestParameters"

    # Represents a map of Velocity templates that are applied on the request
    # payload based on the value of the Content-Type header sent by the
    # client. The content type value is the key in this map, and the
    # template (as a String) is the value. Supported only for WebSocket
    # APIs.
    member request_templates : ::Hash(::String, ::String), "requestTemplates"

    # Supported only for HTTP APIs. You use response parameters to transform
    # the HTTP response from a backend integration before returning the
    # response to clients. Specify a key-value map from a selection key to
    # response parameters. The selection key must be a valid HTTP status
    # code within the range of 200-599. Response parameters are a key-value
    # map. The key must match pattern <action>:<header>.<location> or
    # overwrite.statuscode. The action can be append, overwrite or remove.
    # The value can be a static value, or map to response data, stage
    # variables, or context variables that are evaluated at runtime. To
    # learn more, see [Transforming API requests and
    # responses](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-parameter-mapping.html).
    member response_parameters : ::Hash(::String, ::Hash(::String, ::String)), "responseParameters"

    # The template selection expression for the integration. Supported only
    # for WebSocket APIs.
    member template_selection_expression : ::String, "templateSelectionExpression"

    # Custom timeout between 50 and 29,000 milliseconds for WebSocket APIs
    # and between 50 and 30,000 milliseconds for HTTP APIs. The default
    # timeout is 29 seconds for WebSocket APIs and 30 seconds for HTTP APIs.
    member timeout_in_millis : ::Int32, "timeoutInMillis"

    # The TLS configuration for a private integration. If you specify a TLS
    # configuration, private integration traffic uses the HTTPS protocol.
    # Supported only for HTTP APIs.
    member tls_config : AWS::ApiGatewayV2::TlsConfig, "tlsConfig"

    define_shape_methods
  end

  # Represents an integration response.
  class IntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Supported only for WebSocket APIs. Specifies how to handle response
    # payload content type conversions. Supported values are
    # CONVERT_TO_BINARY and CONVERT_TO_TEXT, with the following behaviors:
    #
    # CONVERT_TO_BINARY: Converts a response payload from a Base64-encoded
    # string to the corresponding binary blob.
    #
    # CONVERT_TO_TEXT: Converts a response payload from a binary blob to a
    # Base64-encoded string.
    #
    # If this property is not defined, the response payload will be passed
    # through from the integration response to the route response or method
    # response without modification.
    member content_handling_strategy : (AWS::ApiGatewayV2::ContentHandlingStrategy | ::String), "contentHandlingStrategy", converter: AWS::ApiGatewayV2::Converters::ContentHandlingStrategy

    # The integration response ID.
    member integration_response_id : ::String, "integrationResponseId"

    # **Required.**
    # The integration response key.
    member integration_response_key : ::String, "integrationResponseKey", required: true

    # A key-value map specifying response parameters that are passed to the
    # method response from the backend. The key is a method response header
    # parameter name and the mapped value is an integration response header
    # value, a static value enclosed within a pair of single quotes, or a
    # JSON expression from the integration response body. The mapping key
    # must match the pattern of method.response.header.{name}, where name is
    # a valid and unique header name. The mapped non-static value must match
    # the pattern of integration.response.header.{name} or
    # integration.response.body.{JSON-expression}, where name is a valid and
    # unique response header name and JSON-expression is a valid JSON
    # expression without the $ prefix.
    member response_parameters : ::Hash(::String, ::String), "responseParameters"

    # The collection of response templates for the integration response as a
    # string-to-string map of key-value pairs. Response templates are
    # represented as a key/value map, with a content-type as the key and a
    # template as the value.
    member response_templates : ::Hash(::String, ::String), "responseTemplates"

    # The template selection expressions for the integration response.
    member template_selection_expression : ::String, "templateSelectionExpression"

    define_shape_methods
  end

  # Represents an API method integration type.
  ::AWS::Core.define_aws_enum(::AWS::ApiGatewayV2::IntegrationType, IntegrationType,
    {Aws, "AWS", ""},
    {Http, "HTTP", ""},
    {Mock, "MOCK", ""},
    {HttpProxy, "HTTP_PROXY", ""},
    {AwsProxy, "AWS_PROXY", ""},
  )

  # The IP address types that can invoke your API or domain name.
  ::AWS::Core.define_aws_enum(::AWS::ApiGatewayV2::IpAddressType, IpAddressType,
    {Ipv4, "ipv4", ""},
    {Dualstack, "dualstack", ""},
  )

  # Represents the configuration of a JWT authorizer. Required for the JWT
  # authorizer type. Supported only for HTTP APIs.
  class JWTConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of the intended recipients of the JWT. A valid JWT must provide
    # an aud that matches at least one entry in this list. See [RFC
    # 7519](https://tools.ietf.org/html/rfc7519#section-4.1.3). Supported
    # only for HTTP APIs.
    member audience : ::Array(::String), "audience"

    # The base domain of the identity provider that issues JSON Web Tokens.
    # For example, an Amazon Cognito user pool has the following format:
    # https://cognito-idp.{region}.amazonaws.com/{userPoolId} . Required for
    # the JWT authorizer type. Supported only for HTTP APIs.
    member issuer : ::String, "issuer"

    define_shape_methods
  end

  class ListPortalProductsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of elements to be returned for this resource.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The resource owner of the portal product.
    member resource_owner : ::String, "ResourceOwner", ignore_serialize: true, http: {location: :query, wire: "resourceOwner"}

    define_shape_methods
  end

  class ListPortalProductsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The elements from this collection.
    member items : ::Array(AWS::ApiGatewayV2::PortalProductSummary), "items"

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPortalsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of elements to be returned for this resource.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListPortalsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The elements from this collection.
    member items : ::Array(AWS::ApiGatewayV2::PortalSummary), "items"

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProductPagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of elements to be returned for this resource.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # The portal product identifier.
    member portal_product_id : ::String, "PortalProductId", ignore_serialize: true, required: true, http: {location: :label, wire: "PortalProductId"}

    # The account ID of the resource owner of the portal product.
    member resource_owner_account_id : ::String, "ResourceOwnerAccountId", ignore_serialize: true, http: {location: :query, wire: "resourceOwnerAccountId"}

    define_shape_methods
  end

  class ListProductPagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The elements from this collection.
    member items : ::Array(AWS::ApiGatewayV2::ProductPageSummaryNoBody), "items"

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProductRestEndpointPagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of elements to be returned for this resource.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # The portal product identifier.
    member portal_product_id : ::String, "PortalProductId", ignore_serialize: true, required: true, http: {location: :label, wire: "PortalProductId"}

    # The account ID of the resource owner of the portal product.
    member resource_owner_account_id : ::String, "ResourceOwnerAccountId", ignore_serialize: true, http: {location: :query, wire: "resourceOwnerAccountId"}

    define_shape_methods
  end

  class ListProductRestEndpointPagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The elements from this collection.
    member items : ::Array(AWS::ApiGatewayV2::ProductRestEndpointPageSummaryNoBody), "items"

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRoutingRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain name.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The domain name ID.
    member domain_name_id : ::String, "DomainNameId", ignore_serialize: true, http: {location: :query, wire: "domainNameId"}

    # The maximum number of elements to be returned for this resource.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The next page of elements from this collection. Not valid for the last
    # element of the collection.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListRoutingRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member next_token : ::String, "nextToken"

    # The routing rules.
    member routing_rules : ::Array(AWS::ApiGatewayV2::RoutingRule), "routingRules"

    define_shape_methods
  end

  # The logging level.
  ::AWS::Core.define_aws_enum(::AWS::ApiGatewayV2::LoggingLevel, LoggingLevel,
    {Error, "ERROR", ""},
    {Info, "INFO", ""},
    {Off, "OFF", ""},
  )

  # Represents a data model for an API. Supported only for WebSocket APIs.
  # See [Create Models and Mapping Templates for Request and Response
  # Mappings](https://docs.aws.amazon.com/apigateway/latest/developerguide/models-mappings.html).
  class Model
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content-type for the model, for example, "application/json".
    member content_type : ::String, "contentType"

    # The description of the model.
    member description : ::String, "description"

    # The model identifier.
    member model_id : ::String, "modelId"

    # **Required.**
    # The name of the model. Must be alphanumeric.
    member name : ::String, "name", required: true

    # The schema for the model. For application/json models, this should be
    # JSON schema draft 4 model.
    member schema : ::String, "schema"

    define_shape_methods
  end

  class MutualTlsAuthentication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An Amazon S3 URL that specifies the truststore for mutual TLS
    # authentication, for example, s3://bucket-name/key-name. The truststore
    # can contain certificates from public or private certificate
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

  class MutualTlsAuthenticationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An Amazon S3 URL that specifies the truststore for mutual TLS
    # authentication, for example, s3://bucket-name/key-name. The truststore
    # can contain certificates from public or private certificate
    # authorities. To update the truststore, upload a new version to S3, and
    # then update your custom domain name to use the new version. To update
    # the truststore, you must have permissions to access the S3 object.
    member truststore_uri : ::String, "truststoreUri"

    # The version of the S3 object that contains your truststore. To specify
    # a version, you must have versioning enabled for the S3 bucket.
    member truststore_version : ::String, "truststoreVersion"

    define_shape_methods
  end

  # The none option.
  class None
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the error encountered.
    member message : ::String, "message"

    # The resource type.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The resource specified in the request was not found. See the message
  # field for more information.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Validation constraints imposed on parameters of a request (path, query
  # string, headers).
  class ParameterConstraints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether or not the parameter is required.
    member required : ::Bool, "required"

    define_shape_methods
  end

  # Represents passthrough behavior for an integration response. Supported
  # only for WebSocket APIs.
  ::AWS::Core.define_aws_enum(::AWS::ApiGatewayV2::PassthroughBehavior, PassthroughBehavior,
    {WhenNoMatch, "WHEN_NO_MATCH", ""},
    {Never, "NEVER", ""},
    {WhenNoTemplates, "WHEN_NO_TEMPLATES", ""},
  )

  # Contains the content that is visible to portal consumers including the
  # themes, display names, and description.
  class PortalContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A description of the portal.
    member description : ::String, "description"

    # **Required.**
    # The display name for the portal.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The theme for the portal.
    member theme : AWS::ApiGatewayV2::PortalTheme, "theme", required: true

    define_shape_methods
  end

  # Represents a portal product.
  class PortalProductSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The description.
    member description : ::String, "description", required: true

    # **Required.**
    # The display name of a portal product.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The timestamp when the portal product was last modified.
    member last_modified : ::Time, "lastModified", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The ARN of a portal product.
    member portal_product_arn : ::String, "portalProductArn", required: true

    # **Required.**
    # The portal product identifier.
    member portal_product_id : ::String, "portalProductId", required: true

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Represents a portal summary.
  class PortalSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The authorization of the portal.
    member authorization : AWS::ApiGatewayV2::Authorization, "authorization", required: true

    # **Required.**
    # The endpoint configuration of the portal.
    member endpoint_configuration : AWS::ApiGatewayV2::EndpointConfigurationResponse, "endpointConfiguration", required: true

    # **Required.**
    # The ARNs of the portal products included in the portal.
    member included_portal_product_arns : ::Array(::String), "includedPortalProductArns", required: true

    # **Required.**
    # The timestamp when the portal was last modified.
    member last_modified : ::Time, "lastModified", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The timestamp when the portal was last published.
    member last_published : ::Time, "lastPublished", converter: AWS::JSON::DateTimeStringConverter

    # The description of the portal the last time it was published.
    member last_published_description : ::String, "lastPublishedDescription"

    # **Required.**
    # The ARN of the portal.
    member portal_arn : ::String, "portalArn", required: true

    # **Required.**
    # Contains the content that is visible to portal consumers including the
    # themes, display names, and description.
    member portal_content : AWS::ApiGatewayV2::PortalContent, "portalContent", required: true

    # **Required.**
    # The portal identifier.
    member portal_id : ::String, "portalId", required: true

    # Represents the preview endpoint and the any possible error messages
    # during preview generation.
    member preview : AWS::ApiGatewayV2::Preview, "preview"

    # The publish status.
    member publish_status : (AWS::ApiGatewayV2::PublishStatus | ::String), "publishStatus", converter: AWS::ApiGatewayV2::Converters::PublishStatus

    # The CloudWatch RUM app monitor name.
    member rum_app_monitor_name : ::String, "rumAppMonitorName"

    # The status exception information.
    member status_exception : AWS::ApiGatewayV2::StatusException, "statusException"

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Defines the theme for a portal.
  class PortalTheme
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Defines custom color values.
    member custom_colors : AWS::ApiGatewayV2::CustomColors, "customColors", required: true

    # The timestamp when the logo was last uploaded.
    member logo_last_uploaded : ::Time, "logoLastUploaded", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Contains the preview status and preview URL.
  class Preview
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the preview.
    member preview_status : (AWS::ApiGatewayV2::PreviewStatus | ::String), "previewStatus", converter: AWS::ApiGatewayV2::Converters::PreviewStatus, required: true

    # The URL of the preview.
    member preview_url : ::String, "previewUrl"

    # The status exception information.
    member status_exception : AWS::ApiGatewayV2::StatusException, "statusException"

    define_shape_methods
  end

  class PreviewPortalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The portal identifier.
    member portal_id : ::String, "PortalId", ignore_serialize: true, required: true, http: {location: :label, wire: "PortalId"}

    define_shape_methods
  end

  class PreviewPortalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents the preview status.
  ::AWS::Core.define_aws_enum(::AWS::ApiGatewayV2::PreviewStatus, PreviewStatus,
    {PreviewInProgress, "PREVIEW_IN_PROGRESS", ""},
    {PreviewFailed, "PREVIEW_FAILED", ""},
    {PreviewReady, "PREVIEW_READY", ""},
  )

  # Represents a product page summary without listing any page content.
  class ProductPageSummaryNoBody
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The timestamp when the product page was last modified.
    member last_modified : ::Time, "lastModified", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The page title.
    member page_title : ::String, "pageTitle", required: true

    # **Required.**
    # The ARN of the product page.
    member product_page_arn : ::String, "productPageArn", required: true

    # **Required.**
    # The product page identifier.
    member product_page_id : ::String, "productPageId", required: true

    define_shape_methods
  end

  # A summary of a product REST endpoint page, without providing the page
  # content.
  class ProductRestEndpointPageSummaryNoBody
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The endpoint of the product REST endpoint page.
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    # The timestamp when the product REST endpoint page was last modified.
    member last_modified : ::Time, "lastModified", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The operation name of the product REST endpoint.
    member operation_name : ::String, "operationName"

    # **Required.**
    # The ARN of the product REST endpoint page.
    member product_rest_endpoint_page_arn : ::String, "productRestEndpointPageArn", required: true

    # **Required.**
    # The product REST endpoint page identifier.
    member product_rest_endpoint_page_id : ::String, "productRestEndpointPageId", required: true

    # **Required.**
    # The REST endpoint identifier.
    member rest_endpoint_identifier : AWS::ApiGatewayV2::RestEndpointIdentifier, "restEndpointIdentifier", required: true

    # **Required.**
    # The status.
    member status : (AWS::ApiGatewayV2::Status | ::String), "status", converter: AWS::ApiGatewayV2::Converters::Status, required: true

    # The status exception information.
    member status_exception : AWS::ApiGatewayV2::StatusException, "statusException"

    # **Required.**
    # The try it state of a product REST endpoint page.
    member try_it_state : (AWS::ApiGatewayV2::TryItState | ::String), "tryItState", converter: AWS::ApiGatewayV2::Converters::TryItState, required: true

    define_shape_methods
  end

  # Represents a protocol type.
  ::AWS::Core.define_aws_enum(::AWS::ApiGatewayV2::ProtocolType, ProtocolType,
    {Websocket, "WEBSOCKET", ""},
    {Http, "HTTP", ""},
  )

  # The request body for the post operation.
  class PublishPortalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The description of the portal. When the portal is published, this
    # description becomes the last published description.
    member description : ::String, "description"

    # **Required.**
    # The portal identifier.
    member portal_id : ::String, "PortalId", ignore_serialize: true, required: true, http: {location: :label, wire: "PortalId"}

    define_shape_methods
  end

  class PublishPortalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents a publish status.
  ::AWS::Core.define_aws_enum(::AWS::ApiGatewayV2::PublishStatus, PublishStatus,
    {Published, "PUBLISHED", ""},
    {PublishInProgress, "PUBLISH_IN_PROGRESS", ""},
    {PublishFailed, "PUBLISH_FAILED", ""},
    {DisableInProgress, "DISABLE_IN_PROGRESS", ""},
    {DisableFailed, "DISABLE_FAILED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The request body for the put operation.
  class PutPortalProductSharingPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The product sharing policy.
    member policy_document : ::String, "policyDocument", required: true

    # **Required.**
    # The portal product identifier.
    member portal_product_id : ::String, "PortalProductId", ignore_serialize: true, required: true, http: {location: :label, wire: "PortalProductId"}

    define_shape_methods
  end

  class PutPortalProductSharingPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutRoutingRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The routing rule action.
    member actions : ::Array(AWS::ApiGatewayV2::RoutingRuleAction), "actions", required: true

    # **Required.**
    # The routing rule condition.
    member conditions : ::Array(AWS::ApiGatewayV2::RoutingRuleCondition), "conditions", required: true

    # **Required.**
    # The domain name.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The domain name ID.
    member domain_name_id : ::String, "DomainNameId", ignore_serialize: true, http: {location: :query, wire: "domainNameId"}

    # **Required.**
    # The routing rule priority.
    member priority : ::Int32, "priority", required: true

    # **Required.**
    # The routing rule ID.
    member routing_rule_id : ::String, "RoutingRuleId", ignore_serialize: true, required: true, http: {location: :label, wire: "RoutingRuleId"}

    define_shape_methods
  end

  class PutRoutingRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The routing rule action.
    member actions : ::Array(AWS::ApiGatewayV2::RoutingRuleAction), "actions"

    # The conditions of the routing rule.
    member conditions : ::Array(AWS::ApiGatewayV2::RoutingRuleCondition), "conditions"

    # The routing rule priority.
    member priority : ::Int32, "priority"

    # The routing rule ARN.
    member routing_rule_arn : ::String, "routingRuleArn"

    # The routing rule ID.
    member routing_rule_id : ::String, "routingRuleId"

    define_shape_methods
  end

  class ReimportApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # Specifies how to interpret the base path of the API during import.
    # Valid values are ignore, prepend, and split. The default value is
    # ignore. To learn more, see [Set the OpenAPI basePath
    # Property](https://docs.aws.amazon.com/apigateway/latest/developerguide/api-gateway-import-api-basePath.html).
    # Supported only for HTTP APIs.
    member basepath : ::String, "Basepath", ignore_serialize: true, http: {location: :query, wire: "basepath"}

    # **Required.**
    # The OpenAPI definition. Supported only for HTTP APIs.
    member body : ::String, "body", required: true

    # Specifies whether to rollback the API creation when a warning is
    # encountered. By default, API creation continues if a warning is
    # encountered.
    member fail_on_warnings : ::Bool, "FailOnWarnings", ignore_serialize: true, http: {location: :query, wire: "failOnWarnings"}

    define_shape_methods
  end

  class ReimportApiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URI of the API, of the form
    # {api-id}.execute-api.{region}.amazonaws.com. The stage name is
    # typically appended to this URI to form a complete path to a deployed
    # API stage.
    member api_endpoint : ::String, "apiEndpoint"

    # Specifies whether an API is managed by API Gateway. You can't update
    # or delete a managed API by using API Gateway. A managed API can be
    # deleted only through the tooling or service that created it.
    member api_gateway_managed : ::Bool, "apiGatewayManaged"

    # The API ID.
    member api_id : ::String, "apiId"

    # An API key selection expression. Supported only for WebSocket APIs.
    # See [API Key Selection
    # Expressions](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-api-selection-expressions.html#apigateway-websocket-api-apikey-selection-expressions).
    member api_key_selection_expression : ::String, "apiKeySelectionExpression"

    # A CORS configuration. Supported only for HTTP APIs.
    member cors_configuration : AWS::ApiGatewayV2::Cors, "corsConfiguration"

    # The timestamp when the API was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter

    # The description of the API.
    member description : ::String, "description"

    # Avoid validating models when creating a deployment. Supported only for
    # WebSocket APIs.
    member disable_schema_validation : ::Bool, "disableSchemaValidation"

    # Specifies whether clients can invoke your API by using the default
    # execute-api endpoint. By default, clients can invoke your API with the
    # default https://{api_id}.execute-api.{region}.amazonaws.com endpoint.
    # To require that clients use a custom domain name to invoke your API,
    # disable the default endpoint.
    member disable_execute_api_endpoint : ::Bool, "disableExecuteApiEndpoint"

    # The validation information during API import. This may include
    # particular properties of your OpenAPI definition which are ignored
    # during import. Supported only for HTTP APIs.
    member import_info : ::Array(::String), "importInfo"

    # The IP address types that can invoke the API.
    member ip_address_type : (AWS::ApiGatewayV2::IpAddressType | ::String), "ipAddressType", converter: AWS::ApiGatewayV2::Converters::IpAddressType

    # The name of the API.
    member name : ::String, "name"

    # The API protocol.
    member protocol_type : (AWS::ApiGatewayV2::ProtocolType | ::String), "protocolType", converter: AWS::ApiGatewayV2::Converters::ProtocolType

    # The route selection expression for the API. For HTTP APIs, the
    # routeSelectionExpression must be ${request.method} ${request.path}. If
    # not provided, this will be the default for HTTP APIs. This property is
    # required for WebSocket APIs.
    member route_selection_expression : ::String, "routeSelectionExpression"

    # A collection of tags associated with the API.
    member tags : ::Hash(::String, ::String), "tags"

    # A version identifier for the API.
    member version : ::String, "version"

    # The warning messages reported when failonwarnings is turned on during
    # API import.
    member warnings : ::Array(::String), "warnings"

    define_shape_methods
  end

  class ResetAuthorizersCacheRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # **Required.**
    # The stage name. Stage names can contain only alphanumeric characters,
    # hyphens, and underscores, or be $default. Maximum length is 128
    # characters.
    member stage_name : ::String, "StageName", ignore_serialize: true, required: true, http: {location: :label, wire: "StageName"}

    define_shape_methods
  end

  # The REST API endpoint identifier.
  class RestEndpointIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier parts of the REST endpoint identifier.
    member identifier_parts : AWS::ApiGatewayV2::IdentifierParts, "identifierParts"

    define_shape_methods
  end

  # Represents a route.
  class Route
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether a route is managed by API Gateway. If you created an
    # API using quick create, the $default route is managed by API Gateway.
    # You can't modify the $default route key.
    member api_gateway_managed : ::Bool, "apiGatewayManaged"

    # Specifies whether an API key is required for this route. Supported
    # only for WebSocket APIs.
    member api_key_required : ::Bool, "apiKeyRequired"

    # A list of authorization scopes configured on a route. The scopes are
    # used with a JWT authorizer to authorize the method invocation. The
    # authorization works by matching the route scopes against the scopes
    # parsed from the access token in the incoming request. The method
    # invocation is authorized if any route scope matches a claimed scope in
    # the access token. Otherwise, the invocation is not authorized. When
    # the route scope is configured, the client must provide an access token
    # instead of an identity token for authorization purposes.
    member authorization_scopes : ::Array(::String), "authorizationScopes"

    # The authorization type for the route. For WebSocket APIs, valid values
    # are NONE for open access, AWS_IAM for using AWS IAM permissions, and
    # CUSTOM for using a Lambda authorizer For HTTP APIs, valid values are
    # NONE for open access, JWT for using JSON Web Tokens, AWS_IAM for using
    # AWS IAM permissions, and CUSTOM for using a Lambda authorizer.
    member authorization_type : (AWS::ApiGatewayV2::AuthorizationType | ::String), "authorizationType", converter: AWS::ApiGatewayV2::Converters::AuthorizationType

    # The identifier of the Authorizer resource to be associated with this
    # route. The authorizer identifier is generated by API Gateway when you
    # created the authorizer.
    member authorizer_id : ::String, "authorizerId"

    # The model selection expression for the route. Supported only for
    # WebSocket APIs.
    member model_selection_expression : ::String, "modelSelectionExpression"

    # The operation name for the route.
    member operation_name : ::String, "operationName"

    # The request models for the route. Supported only for WebSocket APIs.
    member request_models : ::Hash(::String, ::String), "requestModels"

    # The request parameters for the route. Supported only for WebSocket
    # APIs.
    member request_parameters : ::Hash(::String, AWS::ApiGatewayV2::ParameterConstraints), "requestParameters"

    # The route ID.
    member route_id : ::String, "routeId"

    # **Required.**
    # The route key for the route.
    member route_key : ::String, "routeKey", required: true

    # The route response selection expression for the route. Supported only
    # for WebSocket APIs.
    member route_response_selection_expression : ::String, "routeResponseSelectionExpression"

    # The target for the route.
    member target : ::String, "target"

    define_shape_methods
  end

  # Represents a route response.
  class RouteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Represents the model selection expression of a route response.
    # Supported only for WebSocket APIs.
    member model_selection_expression : ::String, "modelSelectionExpression"

    # Represents the response models of a route response.
    member response_models : ::Hash(::String, ::String), "responseModels"

    # Represents the response parameters of a route response.
    member response_parameters : ::Hash(::String, AWS::ApiGatewayV2::ParameterConstraints), "responseParameters"

    # Represents the identifier of a route response.
    member route_response_id : ::String, "routeResponseId"

    # **Required.**
    # Represents the route response key of a route response.
    member route_response_key : ::String, "routeResponseKey", required: true

    define_shape_methods
  end

  # Represents a collection of route settings.
  class RouteSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether (true) or not (false) data trace logging is enabled
    # for this route. This property affects the log entries pushed to Amazon
    # CloudWatch Logs. Supported only for WebSocket APIs.
    member data_trace_enabled : ::Bool, "dataTraceEnabled"

    # Specifies whether detailed metrics are enabled.
    member detailed_metrics_enabled : ::Bool, "detailedMetricsEnabled"

    # Specifies the logging level for this route: INFO, ERROR, or OFF. This
    # property affects the log entries pushed to Amazon CloudWatch Logs.
    # Supported only for WebSocket APIs.
    member logging_level : (AWS::ApiGatewayV2::LoggingLevel | ::String), "loggingLevel", converter: AWS::ApiGatewayV2::Converters::LoggingLevel

    # Specifies the throttling burst limit.
    member throttling_burst_limit : ::Int32, "throttlingBurstLimit"

    # Specifies the throttling rate limit.
    member throttling_rate_limit : ::Float64, "throttlingRateLimit", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApiGatewayV2::RoutingMode, RoutingMode,
    {ApiMappingOnly, "API_MAPPING_ONLY", ""},
    {RoutingRuleOnly, "ROUTING_RULE_ONLY", ""},
    {RoutingRuleThenApiMapping, "ROUTING_RULE_THEN_API_MAPPING", ""},
  )

  # Represents a routing rule.
  class RoutingRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The routing rule action.
    member actions : ::Array(AWS::ApiGatewayV2::RoutingRuleAction), "actions"

    # The routing rule condition.
    member conditions : ::Array(AWS::ApiGatewayV2::RoutingRuleCondition), "conditions"

    # The routing rule priority.
    member priority : ::Int32, "priority"

    # The routing rule ARN.
    member routing_rule_arn : ::String, "routingRuleArn"

    # The routing rule ID.
    member routing_rule_id : ::String, "routingRuleId"

    define_shape_methods
  end

  # The routing rule action.
  class RoutingRuleAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member invoke_api : AWS::ApiGatewayV2::RoutingRuleActionInvokeApi, "invokeApi", required: true

    define_shape_methods
  end

  # Represents an InvokeApi action.
  class RoutingRuleActionInvokeApi
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member api_id : ::String, "apiId", required: true

    # **Required.**
    member stage : ::String, "stage", required: true

    # The strip base path setting.
    member strip_base_path : ::Bool, "stripBasePath"

    define_shape_methods
  end

  # Represents a routing rule condition.
  class RoutingRuleCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The base path to be matched.
    member match_base_paths : AWS::ApiGatewayV2::RoutingRuleMatchBasePaths, "matchBasePaths"

    # The headers to be matched.
    member match_headers : AWS::ApiGatewayV2::RoutingRuleMatchHeaders, "matchHeaders"

    define_shape_methods
  end

  # Represents a MatchBasePaths condition.
  class RoutingRuleMatchBasePaths
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string of the case sensitive base path to be matched.
    member any_of : ::Array(::String), "anyOf", required: true

    define_shape_methods
  end

  # Represents a MatchHeaderValue.
  class RoutingRuleMatchHeaderValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member header : ::String, "header", required: true

    # **Required.**
    member value_glob : ::String, "valueGlob", required: true

    define_shape_methods
  end

  # Represents a MatchHeaders condition.
  class RoutingRuleMatchHeaders
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The header name and header value glob to be matched. The matchHeaders
    # condition is matched if any of the header name and header value globs
    # are matched.
    member any_of : ::Array(AWS::ApiGatewayV2::RoutingRuleMatchHeaderValue), "anyOf", required: true

    define_shape_methods
  end

  # Contains the section name and list of product REST endpoints for a
  # product.
  class Section
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARNs of the product REST endpoint pages in a portal product.
    member product_rest_endpoint_page_arns : ::Array(::String), "productRestEndpointPageArns", required: true

    # **Required.**
    # The section name.
    member section_name : ::String, "sectionName", required: true

    define_shape_methods
  end

  # The Transport Layer Security (TLS) version of the security policy for
  # this domain name. The valid values are TLS_1_0 and TLS_1_2.
  ::AWS::Core.define_aws_enum(::AWS::ApiGatewayV2::SecurityPolicy, SecurityPolicy,
    {Tls10, "TLS_1_0", ""},
    {Tls12, "TLS_1_2", ""},
  )

  # Represents an API stage.
  class Stage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Settings for logging access in this stage.
    member access_log_settings : AWS::ApiGatewayV2::AccessLogSettings, "accessLogSettings"

    # Specifies whether a stage is managed by API Gateway. If you created an
    # API using quick create, the $default stage is managed by API Gateway.
    # You can't modify the $default stage.
    member api_gateway_managed : ::Bool, "apiGatewayManaged"

    # Specifies whether updates to an API automatically trigger a new
    # deployment. The default value is false.
    member auto_deploy : ::Bool, "autoDeploy"

    # The identifier of a client certificate for a Stage. Supported only for
    # WebSocket APIs.
    member client_certificate_id : ::String, "clientCertificateId"

    # The timestamp when the stage was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter

    # Default route settings for the stage.
    member default_route_settings : AWS::ApiGatewayV2::RouteSettings, "defaultRouteSettings"

    # The identifier of the Deployment that the Stage is associated with.
    # Can't be updated if autoDeploy is enabled.
    member deployment_id : ::String, "deploymentId"

    # The description of the stage.
    member description : ::String, "description"

    # Describes the status of the last deployment of a stage. Supported only
    # for stages with autoDeploy enabled.
    member last_deployment_status_message : ::String, "lastDeploymentStatusMessage"

    # The timestamp when the stage was last updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::DateTimeStringConverter

    # Route settings for the stage, by routeKey.
    member route_settings : ::Hash(::String, AWS::ApiGatewayV2::RouteSettings), "routeSettings"

    # **Required.**
    # The name of the stage.
    member stage_name : ::String, "stageName", required: true

    # A map that defines the stage variables for a stage resource. Variable
    # names can have alphanumeric and underscore characters, and the values
    # must match [A-Za-z0-9-._~:/?#&=,]+.
    member stage_variables : ::Hash(::String, ::String), "stageVariables"

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The status.
  ::AWS::Core.define_aws_enum(::AWS::ApiGatewayV2::Status, Status,
    {Available, "AVAILABLE", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
  )

  # Represents a StatusException.
  class StatusException
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception.
    member exception : ::String, "exception"

    # The error message.
    member message : ::String, "message"

    define_shape_methods
  end

  # Creates a new Tag resource to represent a tag.
  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource ARN for the tag.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The TLS configuration for a private integration. If you specify a TLS
  # configuration, private integration traffic uses the HTTPS protocol.
  # Supported only for HTTP APIs.
  class TlsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If you specify a server name, API Gateway uses it to verify the
    # hostname on the integration's certificate. The server name is also
    # included in the TLS handshake to support Server Name Indication (SNI)
    # or virtual hosting.
    member server_name_to_verify : ::String, "serverNameToVerify"

    define_shape_methods
  end

  # The TLS configuration for a private integration. If you specify a TLS
  # configuration, private integration traffic uses the HTTPS protocol.
  # Supported only for HTTP APIs.
  class TlsConfigInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If you specify a server name, API Gateway uses it to verify the
    # hostname on the integration's certificate. The server name is also
    # included in the TLS handshake to support Server Name Indication (SNI)
    # or virtual hosting.
    member server_name_to_verify : ::String, "serverNameToVerify"

    define_shape_methods
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The limit type.
    member limit_type : ::String, "limitType"

    # Describes the error encountered.
    member message : ::String, "message"

    define_shape_methods
  end

  # A limit has been exceeded. See the accompanying error message for
  # details.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message"
  end

  # Represents the try it state for a product REST endpoint page.
  ::AWS::Core.define_aws_enum(::AWS::ApiGatewayV2::TryItState, TryItState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource ARN for the tag.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The Tag keys to delete
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  # Updates an ApiMapping.
  class UpdateApiMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "apiId", required: true

    # **Required.**
    # The API mapping identifier.
    member api_mapping_id : ::String, "ApiMappingId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiMappingId"}

    # The API mapping key.
    member api_mapping_key : ::String, "apiMappingKey"

    # **Required.**
    # The domain name.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The API stage.
    member stage : ::String, "stage"

    define_shape_methods
  end

  class UpdateApiMappingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The API identifier.
    member api_id : ::String, "apiId"

    # The API mapping identifier.
    member api_mapping_id : ::String, "apiMappingId"

    # The API mapping key.
    member api_mapping_key : ::String, "apiMappingKey"

    # The API stage.
    member stage : ::String, "stage"

    define_shape_methods
  end

  # Updates an Api.
  class UpdateApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # An API key selection expression. Supported only for WebSocket APIs.
    # See [API Key Selection
    # Expressions](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-api-selection-expressions.html#apigateway-websocket-api-apikey-selection-expressions).
    member api_key_selection_expression : ::String, "apiKeySelectionExpression"

    # A CORS configuration. Supported only for HTTP APIs.
    member cors_configuration : AWS::ApiGatewayV2::Cors, "corsConfiguration"

    # This property is part of quick create. It specifies the credentials
    # required for the integration, if any. For a Lambda integration, three
    # options are available. To specify an IAM Role for API Gateway to
    # assume, use the role's Amazon Resource Name (ARN). To require that the
    # caller's identity be passed through from the request, specify
    # arn:aws:iam::*:user/*. To use resource-based permissions on supported
    # AWS services, don't specify this parameter. Currently, this property
    # is not used for HTTP integrations. If provided, this value replaces
    # the credentials associated with the quick create integration.
    # Supported only for HTTP APIs.
    member credentials_arn : ::String, "credentialsArn"

    # The description of the API.
    member description : ::String, "description"

    # Avoid validating models when creating a deployment. Supported only for
    # WebSocket APIs.
    member disable_schema_validation : ::Bool, "disableSchemaValidation"

    # Specifies whether clients can invoke your API by using the default
    # execute-api endpoint. By default, clients can invoke your API with the
    # default https://{api_id}.execute-api.{region}.amazonaws.com endpoint.
    # To require that clients use a custom domain name to invoke your API,
    # disable the default endpoint.
    member disable_execute_api_endpoint : ::Bool, "disableExecuteApiEndpoint"

    # The IP address types that can invoke your API or domain name.
    member ip_address_type : (AWS::ApiGatewayV2::IpAddressType | ::String), "ipAddressType", converter: AWS::ApiGatewayV2::Converters::IpAddressType

    # The name of the API.
    member name : ::String, "name"

    # This property is part of quick create. If not specified, the route
    # created using quick create is kept. Otherwise, this value replaces the
    # route key of the quick create route. Additional routes may still be
    # added after the API is updated. Supported only for HTTP APIs.
    member route_key : ::String, "routeKey"

    # The route selection expression for the API. For HTTP APIs, the
    # routeSelectionExpression must be ${request.method} ${request.path}. If
    # not provided, this will be the default for HTTP APIs. This property is
    # required for WebSocket APIs.
    member route_selection_expression : ::String, "routeSelectionExpression"

    # This property is part of quick create. For HTTP integrations, specify
    # a fully qualified URL. For Lambda integrations, specify a function
    # ARN. The type of the integration will be HTTP_PROXY or AWS_PROXY,
    # respectively. The value provided updates the integration URI and
    # integration type. You can update a quick-created target, but you can't
    # remove it from an API. Supported only for HTTP APIs.
    member target : ::String, "target"

    # A version identifier for the API.
    member version : ::String, "version"

    define_shape_methods
  end

  class UpdateApiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URI of the API, of the form
    # {api-id}.execute-api.{region}.amazonaws.com. The stage name is
    # typically appended to this URI to form a complete path to a deployed
    # API stage.
    member api_endpoint : ::String, "apiEndpoint"

    # Specifies whether an API is managed by API Gateway. You can't update
    # or delete a managed API by using API Gateway. A managed API can be
    # deleted only through the tooling or service that created it.
    member api_gateway_managed : ::Bool, "apiGatewayManaged"

    # The API ID.
    member api_id : ::String, "apiId"

    # An API key selection expression. Supported only for WebSocket APIs.
    # See [API Key Selection
    # Expressions](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-api-selection-expressions.html#apigateway-websocket-api-apikey-selection-expressions).
    member api_key_selection_expression : ::String, "apiKeySelectionExpression"

    # A CORS configuration. Supported only for HTTP APIs.
    member cors_configuration : AWS::ApiGatewayV2::Cors, "corsConfiguration"

    # The timestamp when the API was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter

    # The description of the API.
    member description : ::String, "description"

    # Avoid validating models when creating a deployment. Supported only for
    # WebSocket APIs.
    member disable_schema_validation : ::Bool, "disableSchemaValidation"

    # Specifies whether clients can invoke your API by using the default
    # execute-api endpoint. By default, clients can invoke your API with the
    # default https://{api_id}.execute-api.{region}.amazonaws.com endpoint.
    # To require that clients use a custom domain name to invoke your API,
    # disable the default endpoint.
    member disable_execute_api_endpoint : ::Bool, "disableExecuteApiEndpoint"

    # The validation information during API import. This may include
    # particular properties of your OpenAPI definition which are ignored
    # during import. Supported only for HTTP APIs.
    member import_info : ::Array(::String), "importInfo"

    # The IP address types that can invoke the API.
    member ip_address_type : (AWS::ApiGatewayV2::IpAddressType | ::String), "ipAddressType", converter: AWS::ApiGatewayV2::Converters::IpAddressType

    # The name of the API.
    member name : ::String, "name"

    # The API protocol.
    member protocol_type : (AWS::ApiGatewayV2::ProtocolType | ::String), "protocolType", converter: AWS::ApiGatewayV2::Converters::ProtocolType

    # The route selection expression for the API. For HTTP APIs, the
    # routeSelectionExpression must be ${request.method} ${request.path}. If
    # not provided, this will be the default for HTTP APIs. This property is
    # required for WebSocket APIs.
    member route_selection_expression : ::String, "routeSelectionExpression"

    # A collection of tags associated with the API.
    member tags : ::Hash(::String, ::String), "tags"

    # A version identifier for the API.
    member version : ::String, "version"

    # The warning messages reported when failonwarnings is turned on during
    # API import.
    member warnings : ::Array(::String), "warnings"

    define_shape_methods
  end

  # Updates an Authorizer.
  class UpdateAuthorizerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # Specifies the required credentials as an IAM role for API Gateway to
    # invoke the authorizer. To specify an IAM role for API Gateway to
    # assume, use the role's Amazon Resource Name (ARN). To use
    # resource-based permissions on the Lambda function, don't specify this
    # parameter.
    member authorizer_credentials_arn : ::String, "authorizerCredentialsArn"

    # **Required.**
    # The authorizer identifier.
    member authorizer_id : ::String, "AuthorizerId", ignore_serialize: true, required: true, http: {location: :label, wire: "AuthorizerId"}

    # Specifies the format of the payload sent to an HTTP API Lambda
    # authorizer. Required for HTTP API Lambda authorizers. Supported values
    # are 1.0 and 2.0. To learn more, see [Working with AWS Lambda
    # authorizers for HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-lambda-authorizer.html).
    member authorizer_payload_format_version : ::String, "authorizerPayloadFormatVersion"

    # The time to live (TTL) for cached authorizer results, in seconds. If
    # it equals 0, authorization caching is disabled. If it is greater than
    # 0, API Gateway caches authorizer responses. The maximum value is 3600,
    # or 1 hour. Supported only for HTTP API Lambda authorizers.
    member authorizer_result_ttl_in_seconds : ::Int32, "authorizerResultTtlInSeconds"

    # The authorizer type. Specify REQUEST for a Lambda function using
    # incoming request parameters. Specify JWT to use JSON Web Tokens
    # (supported only for HTTP APIs).
    member authorizer_type : (AWS::ApiGatewayV2::AuthorizerType | ::String), "authorizerType", converter: AWS::ApiGatewayV2::Converters::AuthorizerType

    # The authorizer's Uniform Resource Identifier (URI). For REQUEST
    # authorizers, this must be a well-formed Lambda function URI, for
    # example,
    # arn:aws:apigateway:us-west-2:lambda:path/2015-03-31/functions/arn:aws:lambda:us-west-2:{account_id}:function:{lambda_function_name}/invocations.
    # In general, the URI has this form:
    # arn:aws:apigateway:{region}:lambda:path/{service_api} , where {region}
    # is the same as the region hosting the Lambda function, path indicates
    # that the remaining substring in the URI should be treated as the path
    # to the resource, including the initial /. For Lambda functions, this
    # is usually of the form
    # /2015-03-31/functions/[FunctionARN]/invocations. Supported only for
    # REQUEST authorizers.
    member authorizer_uri : ::String, "authorizerUri"

    # Specifies whether a Lambda authorizer returns a response in a simple
    # format. By default, a Lambda authorizer must return an IAM policy. If
    # enabled, the Lambda authorizer can return a boolean value instead of
    # an IAM policy. Supported only for HTTP APIs. To learn more, see
    # [Working with AWS Lambda authorizers for HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-lambda-authorizer.html)
    member enable_simple_responses : ::Bool, "enableSimpleResponses"

    # The identity source for which authorization is requested.
    #
    # For a REQUEST authorizer, this is optional. The value is a set of one
    # or more mapping expressions of the specified request parameters. The
    # identity source can be headers, query string parameters, stage
    # variables, and context parameters. For example, if an Auth header and
    # a Name query string parameter are defined as identity sources, this
    # value is route.request.header.Auth, route.request.querystring.Name for
    # WebSocket APIs. For HTTP APIs, use selection expressions prefixed with
    # $, for example, $request.header.Auth, $request.querystring.Name. These
    # parameters are used to perform runtime validation for Lambda-based
    # authorizers by verifying all of the identity-related request
    # parameters are present in the request, not null, and non-empty. Only
    # when this is true does the authorizer invoke the authorizer Lambda
    # function. Otherwise, it returns a 401 Unauthorized response without
    # calling the Lambda function. For HTTP APIs, identity sources are also
    # used as the cache key when caching is enabled. To learn more, see
    # [Working with AWS Lambda authorizers for HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-lambda-authorizer.html).
    #
    # For JWT, a single entry that specifies where to extract the JSON Web
    # Token (JWT) from inbound requests. Currently only header-based and
    # query parameter-based selections are supported, for example
    # $request.header.Authorization.
    member identity_source : ::Array(::String), "identitySource"

    # This parameter is not used.
    member identity_validation_expression : ::String, "identityValidationExpression"

    # Represents the configuration of a JWT authorizer. Required for the JWT
    # authorizer type. Supported only for HTTP APIs.
    member jwt_configuration : AWS::ApiGatewayV2::JWTConfiguration, "jwtConfiguration"

    # The name of the authorizer.
    member name : ::String, "name"

    define_shape_methods
  end

  class UpdateAuthorizerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the required credentials as an IAM role for API Gateway to
    # invoke the authorizer. To specify an IAM role for API Gateway to
    # assume, use the role's Amazon Resource Name (ARN). To use
    # resource-based permissions on the Lambda function, don't specify this
    # parameter. Supported only for REQUEST authorizers.
    member authorizer_credentials_arn : ::String, "authorizerCredentialsArn"

    # The authorizer identifier.
    member authorizer_id : ::String, "authorizerId"

    # Specifies the format of the payload sent to an HTTP API Lambda
    # authorizer. Required for HTTP API Lambda authorizers. Supported values
    # are 1.0 and 2.0. To learn more, see [Working with AWS Lambda
    # authorizers for HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-lambda-authorizer.html).
    member authorizer_payload_format_version : ::String, "authorizerPayloadFormatVersion"

    # The time to live (TTL) for cached authorizer results, in seconds. If
    # it equals 0, authorization caching is disabled. If it is greater than
    # 0, API Gateway caches authorizer responses. The maximum value is 3600,
    # or 1 hour. Supported only for HTTP API Lambda authorizers.
    member authorizer_result_ttl_in_seconds : ::Int32, "authorizerResultTtlInSeconds"

    # The authorizer type. Specify REQUEST for a Lambda function using
    # incoming request parameters. Specify JWT to use JSON Web Tokens
    # (supported only for HTTP APIs).
    member authorizer_type : (AWS::ApiGatewayV2::AuthorizerType | ::String), "authorizerType", converter: AWS::ApiGatewayV2::Converters::AuthorizerType

    # The authorizer's Uniform Resource Identifier (URI). For REQUEST
    # authorizers, this must be a well-formed Lambda function URI, for
    # example,
    # arn:aws:apigateway:us-west-2:lambda:path/2015-03-31/functions/arn:aws:lambda:us-west-2:{account_id}:function:{lambda_function_name}/invocations.
    # In general, the URI has this form:
    # arn:aws:apigateway:{region}:lambda:path/{service_api} , where {region}
    # is the same as the region hosting the Lambda function, path indicates
    # that the remaining substring in the URI should be treated as the path
    # to the resource, including the initial /. For Lambda functions, this
    # is usually of the form
    # /2015-03-31/functions/[FunctionARN]/invocations. Supported only for
    # REQUEST authorizers.
    member authorizer_uri : ::String, "authorizerUri"

    # Specifies whether a Lambda authorizer returns a response in a simple
    # format. If enabled, the Lambda authorizer can return a boolean value
    # instead of an IAM policy. Supported only for HTTP APIs. To learn more,
    # see [Working with AWS Lambda authorizers for HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-lambda-authorizer.html)
    member enable_simple_responses : ::Bool, "enableSimpleResponses"

    # The identity source for which authorization is requested.
    #
    # For a REQUEST authorizer, this is optional. The value is a set of one
    # or more mapping expressions of the specified request parameters. The
    # identity source can be headers, query string parameters, stage
    # variables, and context parameters. For example, if an Auth header and
    # a Name query string parameter are defined as identity sources, this
    # value is route.request.header.Auth, route.request.querystring.Name for
    # WebSocket APIs. For HTTP APIs, use selection expressions prefixed with
    # $, for example, $request.header.Auth, $request.querystring.Name. These
    # parameters are used to perform runtime validation for Lambda-based
    # authorizers by verifying all of the identity-related request
    # parameters are present in the request, not null, and non-empty. Only
    # when this is true does the authorizer invoke the authorizer Lambda
    # function. Otherwise, it returns a 401 Unauthorized response without
    # calling the Lambda function. For HTTP APIs, identity sources are also
    # used as the cache key when caching is enabled. To learn more, see
    # [Working with AWS Lambda authorizers for HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-lambda-authorizer.html).
    #
    # For JWT, a single entry that specifies where to extract the JSON Web
    # Token (JWT) from inbound requests. Currently only header-based and
    # query parameter-based selections are supported, for example
    # $request.header.Authorization.
    member identity_source : ::Array(::String), "identitySource"

    # The validation expression does not apply to the REQUEST authorizer.
    member identity_validation_expression : ::String, "identityValidationExpression"

    # Represents the configuration of a JWT authorizer. Required for the JWT
    # authorizer type. Supported only for HTTP APIs.
    member jwt_configuration : AWS::ApiGatewayV2::JWTConfiguration, "jwtConfiguration"

    # The name of the authorizer.
    member name : ::String, "name"

    define_shape_methods
  end

  # Updates a Deployment.
  class UpdateDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # **Required.**
    # The deployment ID.
    member deployment_id : ::String, "DeploymentId", ignore_serialize: true, required: true, http: {location: :label, wire: "DeploymentId"}

    # The description for the deployment resource.
    member description : ::String, "description"

    define_shape_methods
  end

  class UpdateDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether a deployment was automatically released.
    member auto_deployed : ::Bool, "autoDeployed"

    # The date and time when the Deployment resource was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter

    # The identifier for the deployment.
    member deployment_id : ::String, "deploymentId"

    # The status of the deployment: PENDING, FAILED, or SUCCEEDED.
    member deployment_status : (AWS::ApiGatewayV2::DeploymentStatus | ::String), "deploymentStatus", converter: AWS::ApiGatewayV2::Converters::DeploymentStatus

    # May contain additional feedback on the status of an API deployment.
    member deployment_status_message : ::String, "deploymentStatusMessage"

    # The description for the deployment.
    member description : ::String, "description"

    define_shape_methods
  end

  # Updates a DomainName.
  class UpdateDomainNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain name.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The domain name configurations.
    member domain_name_configurations : ::Array(AWS::ApiGatewayV2::DomainNameConfiguration), "domainNameConfigurations"

    # The mutual TLS authentication configuration for a custom domain name.
    member mutual_tls_authentication : AWS::ApiGatewayV2::MutualTlsAuthenticationInput, "mutualTlsAuthentication"

    # The routing mode.
    member routing_mode : (AWS::ApiGatewayV2::RoutingMode | ::String), "routingMode", converter: AWS::ApiGatewayV2::Converters::RoutingMode

    define_shape_methods
  end

  class UpdateDomainNameResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The API mapping selection expression.
    member api_mapping_selection_expression : ::String, "apiMappingSelectionExpression"

    # The name of the DomainName resource.
    member domain_name : ::String, "domainName"

    # The ARN of the DomainName resource.
    member domain_name_arn : ::String, "domainNameArn"

    # The domain name configurations.
    member domain_name_configurations : ::Array(AWS::ApiGatewayV2::DomainNameConfiguration), "domainNameConfigurations"

    # The mutual TLS authentication configuration for a custom domain name.
    member mutual_tls_authentication : AWS::ApiGatewayV2::MutualTlsAuthentication, "mutualTlsAuthentication"

    # The routing mode.
    member routing_mode : (AWS::ApiGatewayV2::RoutingMode | ::String), "routingMode", converter: AWS::ApiGatewayV2::Converters::RoutingMode

    # The collection of tags associated with a domain name.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Updates an Integration.
  class UpdateIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # The ID of the VPC link for a private integration. Supported only for
    # HTTP APIs.
    member connection_id : ::String, "connectionId"

    # The type of the network connection to the integration endpoint.
    # Specify INTERNET for connections through the public routable internet
    # or VPC_LINK for private connections between API Gateway and resources
    # in a VPC. The default value is INTERNET.
    member connection_type : (AWS::ApiGatewayV2::ConnectionType | ::String), "connectionType", converter: AWS::ApiGatewayV2::Converters::ConnectionType

    # Supported only for WebSocket APIs. Specifies how to handle response
    # payload content type conversions. Supported values are
    # CONVERT_TO_BINARY and CONVERT_TO_TEXT, with the following behaviors:
    #
    # CONVERT_TO_BINARY: Converts a response payload from a Base64-encoded
    # string to the corresponding binary blob.
    #
    # CONVERT_TO_TEXT: Converts a response payload from a binary blob to a
    # Base64-encoded string.
    #
    # If this property is not defined, the response payload will be passed
    # through from the integration response to the route response or method
    # response without modification.
    member content_handling_strategy : (AWS::ApiGatewayV2::ContentHandlingStrategy | ::String), "contentHandlingStrategy", converter: AWS::ApiGatewayV2::Converters::ContentHandlingStrategy

    # Specifies the credentials required for the integration, if any. For
    # AWS integrations, three options are available. To specify an IAM Role
    # for API Gateway to assume, use the role's Amazon Resource Name (ARN).
    # To require that the caller's identity be passed through from the
    # request, specify the string arn:aws:iam::*:user/*. To use
    # resource-based permissions on supported AWS services, specify null.
    member credentials_arn : ::String, "credentialsArn"

    # The description of the integration
    member description : ::String, "description"

    # **Required.**
    # The integration ID.
    member integration_id : ::String, "IntegrationId", ignore_serialize: true, required: true, http: {location: :label, wire: "IntegrationId"}

    # Specifies the integration's HTTP method type.
    member integration_method : ::String, "integrationMethod"

    # Supported only for HTTP API AWS_PROXY integrations. Specifies the AWS
    # service action to invoke. To learn more, see [Integration subtype
    # reference](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-develop-integrations-aws-services-reference.html).
    member integration_subtype : ::String, "integrationSubtype"

    # The integration type of an integration. One of the following:
    #
    # AWS: for integrating the route or method request with an AWS service
    # action, including the Lambda function-invoking action. With the Lambda
    # function-invoking action, this is referred to as the Lambda custom
    # integration. With any other AWS service action, this is known as AWS
    # integration. Supported only for WebSocket APIs.
    #
    # AWS_PROXY: for integrating the route or method request with a Lambda
    # function or other AWS service action. This integration is also
    # referred to as a Lambda proxy integration.
    #
    # HTTP: for integrating the route or method request with an HTTP
    # endpoint. This integration is also referred to as the HTTP custom
    # integration. Supported only for WebSocket APIs.
    #
    # HTTP_PROXY: for integrating the route or method request with an HTTP
    # endpoint, with the client request passed through as-is. This is also
    # referred to as HTTP proxy integration. For HTTP API private
    # integrations, use an HTTP_PROXY integration.
    #
    # MOCK: for integrating the route or method request with API Gateway as
    # a "loopback" endpoint without invoking any backend. Supported only for
    # WebSocket APIs.
    member integration_type : (AWS::ApiGatewayV2::IntegrationType | ::String), "integrationType", converter: AWS::ApiGatewayV2::Converters::IntegrationType

    # For a Lambda integration, specify the URI of a Lambda function.
    #
    # For an HTTP integration, specify a fully-qualified URL.
    #
    # For an HTTP API private integration, specify the ARN of an Application
    # Load Balancer listener, Network Load Balancer listener, or AWS Cloud
    # Map service. If you specify the ARN of an AWS Cloud Map service, API
    # Gateway uses DiscoverInstances to identify resources. You can use
    # query parameters to target specific resources. To learn more, see
    # [DiscoverInstances](https://docs.aws.amazon.com/cloud-map/latest/api/API_DiscoverInstances.html).
    # For private integrations, all resources must be owned by the same AWS
    # account.
    member integration_uri : ::String, "integrationUri"

    # Specifies the pass-through behavior for incoming requests based on the
    # Content-Type header in the request, and the available mapping
    # templates specified as the requestTemplates property on the
    # Integration resource. There are three valid values: WHEN_NO_MATCH,
    # WHEN_NO_TEMPLATES, and NEVER. Supported only for WebSocket APIs.
    #
    # WHEN_NO_MATCH passes the request body for unmapped content types
    # through to the integration backend without transformation.
    #
    # NEVER rejects unmapped content types with an HTTP 415 Unsupported
    # Media Type response.
    #
    # WHEN_NO_TEMPLATES allows pass-through when the integration has no
    # content types mapped to templates. However, if there is at least one
    # content type defined, unmapped content types will be rejected with the
    # same HTTP 415 Unsupported Media Type response.
    member passthrough_behavior : (AWS::ApiGatewayV2::PassthroughBehavior | ::String), "passthroughBehavior", converter: AWS::ApiGatewayV2::Converters::PassthroughBehavior

    # Specifies the format of the payload sent to an integration. Required
    # for HTTP APIs. Supported values for Lambda proxy integrations are 1.0
    # and 2.0. For all other integrations, 1.0 is the only supported value.
    # To learn more, see [Working with AWS Lambda proxy integrations for
    # HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-develop-integrations-lambda.html).
    member payload_format_version : ::String, "payloadFormatVersion"

    # For WebSocket APIs, a key-value map specifying request parameters that
    # are passed from the method request to the backend. The key is an
    # integration request parameter name and the associated value is a
    # method request parameter value or static value that must be enclosed
    # within single quotes and pre-encoded as required by the backend. The
    # method request parameter value must match the pattern of
    # method.request.{location}.{name} , where {location} is querystring,
    # path, or header; and {name} must be a valid and unique method request
    # parameter name.
    #
    # For HTTP API integrations with a specified integrationSubtype, request
    # parameters are a key-value map specifying parameters that are passed
    # to AWS_PROXY integrations. You can provide static values, or map
    # request data, stage variables, or context variables that are evaluated
    # at runtime. To learn more, see [Working with AWS service integrations
    # for HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-develop-integrations-aws-services.html).
    #
    # For HTTP API integrations, without a specified integrationSubtype
    # request parameters are a key-value map specifying how to transform
    # HTTP requests before sending them to the backend. The key should
    # follow the pattern <action>:<header|querystring|path>.<location> where
    # action can be append, overwrite or remove. For values, you can provide
    # static values, or map request data, stage variables, or context
    # variables that are evaluated at runtime. To learn more, see
    # [Transforming API requests and
    # responses](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-parameter-mapping.html).
    member request_parameters : ::Hash(::String, ::String), "requestParameters"

    # Represents a map of Velocity templates that are applied on the request
    # payload based on the value of the Content-Type header sent by the
    # client. The content type value is the key in this map, and the
    # template (as a String) is the value. Supported only for WebSocket
    # APIs.
    member request_templates : ::Hash(::String, ::String), "requestTemplates"

    # Supported only for HTTP APIs. You use response parameters to transform
    # the HTTP response from a backend integration before returning the
    # response to clients. Specify a key-value map from a selection key to
    # response parameters. The selection key must be a valid HTTP status
    # code within the range of 200-599. Response parameters are a key-value
    # map. The key must match pattern <action>:<header>.<location> or
    # overwrite.statuscode. The action can be append, overwrite or remove.
    # The value can be a static value, or map to response data, stage
    # variables, or context variables that are evaluated at runtime. To
    # learn more, see [Transforming API requests and
    # responses](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-parameter-mapping.html).
    member response_parameters : ::Hash(::String, ::Hash(::String, ::String)), "responseParameters"

    # The template selection expression for the integration.
    member template_selection_expression : ::String, "templateSelectionExpression"

    # Custom timeout between 50 and 29,000 milliseconds for WebSocket APIs
    # and between 50 and 30,000 milliseconds for HTTP APIs. The default
    # timeout is 29 seconds for WebSocket APIs and 30 seconds for HTTP APIs.
    member timeout_in_millis : ::Int32, "timeoutInMillis"

    # The TLS configuration for a private integration. If you specify a TLS
    # configuration, private integration traffic uses the HTTPS protocol.
    # Supported only for HTTP APIs.
    member tls_config : AWS::ApiGatewayV2::TlsConfigInput, "tlsConfig"

    define_shape_methods
  end

  # Updates an IntegrationResponses.
  class UpdateIntegrationResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # Supported only for WebSocket APIs. Specifies how to handle response
    # payload content type conversions. Supported values are
    # CONVERT_TO_BINARY and CONVERT_TO_TEXT, with the following behaviors:
    #
    # CONVERT_TO_BINARY: Converts a response payload from a Base64-encoded
    # string to the corresponding binary blob.
    #
    # CONVERT_TO_TEXT: Converts a response payload from a binary blob to a
    # Base64-encoded string.
    #
    # If this property is not defined, the response payload will be passed
    # through from the integration response to the route response or method
    # response without modification.
    member content_handling_strategy : (AWS::ApiGatewayV2::ContentHandlingStrategy | ::String), "contentHandlingStrategy", converter: AWS::ApiGatewayV2::Converters::ContentHandlingStrategy

    # **Required.**
    # The integration ID.
    member integration_id : ::String, "IntegrationId", ignore_serialize: true, required: true, http: {location: :label, wire: "IntegrationId"}

    # **Required.**
    # The integration response ID.
    member integration_response_id : ::String, "IntegrationResponseId", ignore_serialize: true, required: true, http: {location: :label, wire: "IntegrationResponseId"}

    # The integration response key.
    member integration_response_key : ::String, "integrationResponseKey"

    # A key-value map specifying response parameters that are passed to the
    # method response from the backend. The key is a method response header
    # parameter name and the mapped value is an integration response header
    # value, a static value enclosed within a pair of single quotes, or a
    # JSON expression from the integration response body. The mapping key
    # must match the pattern of method.response.header.{name} , where name
    # is a valid and unique header name. The mapped non-static value must
    # match the pattern of integration.response.header.{name} or
    # integration.response.body.{JSON-expression} , where {name} is a valid
    # and unique response header name and {JSON-expression} is a valid JSON
    # expression without the $ prefix.
    member response_parameters : ::Hash(::String, ::String), "responseParameters"

    # The collection of response templates for the integration response as a
    # string-to-string map of key-value pairs. Response templates are
    # represented as a key/value map, with a content-type as the key and a
    # template as the value.
    member response_templates : ::Hash(::String, ::String), "responseTemplates"

    # The template selection expression for the integration response.
    # Supported only for WebSocket APIs.
    member template_selection_expression : ::String, "templateSelectionExpression"

    define_shape_methods
  end

  class UpdateIntegrationResponseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Supported only for WebSocket APIs. Specifies how to handle response
    # payload content type conversions. Supported values are
    # CONVERT_TO_BINARY and CONVERT_TO_TEXT, with the following behaviors:
    #
    # CONVERT_TO_BINARY: Converts a response payload from a Base64-encoded
    # string to the corresponding binary blob.
    #
    # CONVERT_TO_TEXT: Converts a response payload from a binary blob to a
    # Base64-encoded string.
    #
    # If this property is not defined, the response payload will be passed
    # through from the integration response to the route response or method
    # response without modification.
    member content_handling_strategy : (AWS::ApiGatewayV2::ContentHandlingStrategy | ::String), "contentHandlingStrategy", converter: AWS::ApiGatewayV2::Converters::ContentHandlingStrategy

    # The integration response ID.
    member integration_response_id : ::String, "integrationResponseId"

    # The integration response key.
    member integration_response_key : ::String, "integrationResponseKey"

    # A key-value map specifying response parameters that are passed to the
    # method response from the backend. The key is a method response header
    # parameter name and the mapped value is an integration response header
    # value, a static value enclosed within a pair of single quotes, or a
    # JSON expression from the integration response body. The mapping key
    # must match the pattern of method.response.header.{name}, where name is
    # a valid and unique header name. The mapped non-static value must match
    # the pattern of integration.response.header.{name} or
    # integration.response.body.{JSON-expression}, where name is a valid and
    # unique response header name and JSON-expression is a valid JSON
    # expression without the $ prefix.
    member response_parameters : ::Hash(::String, ::String), "responseParameters"

    # The collection of response templates for the integration response as a
    # string-to-string map of key-value pairs. Response templates are
    # represented as a key/value map, with a content-type as the key and a
    # template as the value.
    member response_templates : ::Hash(::String, ::String), "responseTemplates"

    # The template selection expressions for the integration response.
    member template_selection_expression : ::String, "templateSelectionExpression"

    define_shape_methods
  end

  class UpdateIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether an integration is managed by API Gateway. If you
    # created an API using using quick create, the resulting integration is
    # managed by API Gateway. You can update a managed integration, but you
    # can't delete it.
    member api_gateway_managed : ::Bool, "apiGatewayManaged"

    # The ID of the VPC link for a private integration. Supported only for
    # HTTP APIs.
    member connection_id : ::String, "connectionId"

    # The type of the network connection to the integration endpoint.
    # Specify INTERNET for connections through the public routable internet
    # or VPC_LINK for private connections between API Gateway and resources
    # in a VPC. The default value is INTERNET.
    member connection_type : (AWS::ApiGatewayV2::ConnectionType | ::String), "connectionType", converter: AWS::ApiGatewayV2::Converters::ConnectionType

    # Supported only for WebSocket APIs. Specifies how to handle response
    # payload content type conversions. Supported values are
    # CONVERT_TO_BINARY and CONVERT_TO_TEXT, with the following behaviors:
    #
    # CONVERT_TO_BINARY: Converts a response payload from a Base64-encoded
    # string to the corresponding binary blob.
    #
    # CONVERT_TO_TEXT: Converts a response payload from a binary blob to a
    # Base64-encoded string.
    #
    # If this property is not defined, the response payload will be passed
    # through from the integration response to the route response or method
    # response without modification.
    member content_handling_strategy : (AWS::ApiGatewayV2::ContentHandlingStrategy | ::String), "contentHandlingStrategy", converter: AWS::ApiGatewayV2::Converters::ContentHandlingStrategy

    # Specifies the credentials required for the integration, if any. For
    # AWS integrations, three options are available. To specify an IAM Role
    # for API Gateway to assume, use the role's Amazon Resource Name (ARN).
    # To require that the caller's identity be passed through from the
    # request, specify the string arn:aws:iam::*:user/*. To use
    # resource-based permissions on supported AWS services, specify null.
    member credentials_arn : ::String, "credentialsArn"

    # Represents the description of an integration.
    member description : ::String, "description"

    # Represents the identifier of an integration.
    member integration_id : ::String, "integrationId"

    # Specifies the integration's HTTP method type.
    member integration_method : ::String, "integrationMethod"

    # The integration response selection expression for the integration.
    # Supported only for WebSocket APIs. See [Integration Response Selection
    # Expressions](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-api-selection-expressions.html#apigateway-websocket-api-integration-response-selection-expressions).
    member integration_response_selection_expression : ::String, "integrationResponseSelectionExpression"

    # Supported only for HTTP API AWS_PROXY integrations. Specifies the AWS
    # service action to invoke. To learn more, see [Integration subtype
    # reference](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-develop-integrations-aws-services-reference.html).
    member integration_subtype : ::String, "integrationSubtype"

    # The integration type of an integration. One of the following:
    #
    # AWS: for integrating the route or method request with an AWS service
    # action, including the Lambda function-invoking action. With the Lambda
    # function-invoking action, this is referred to as the Lambda custom
    # integration. With any other AWS service action, this is known as AWS
    # integration. Supported only for WebSocket APIs.
    #
    # AWS_PROXY: for integrating the route or method request with a Lambda
    # function or other AWS service action. This integration is also
    # referred to as a Lambda proxy integration.
    #
    # HTTP: for integrating the route or method request with an HTTP
    # endpoint. This integration is also referred to as the HTTP custom
    # integration. Supported only for WebSocket APIs.
    #
    # HTTP_PROXY: for integrating the route or method request with an HTTP
    # endpoint, with the client request passed through as-is. This is also
    # referred to as HTTP proxy integration.
    #
    # MOCK: for integrating the route or method request with API Gateway as
    # a "loopback" endpoint without invoking any backend. Supported only for
    # WebSocket APIs.
    member integration_type : (AWS::ApiGatewayV2::IntegrationType | ::String), "integrationType", converter: AWS::ApiGatewayV2::Converters::IntegrationType

    # For a Lambda integration, specify the URI of a Lambda function.
    #
    # For an HTTP integration, specify a fully-qualified URL.
    #
    # For an HTTP API private integration, specify the ARN of an Application
    # Load Balancer listener, Network Load Balancer listener, or AWS Cloud
    # Map service. If you specify the ARN of an AWS Cloud Map service, API
    # Gateway uses DiscoverInstances to identify resources. You can use
    # query parameters to target specific resources. To learn more, see
    # [DiscoverInstances](https://docs.aws.amazon.com/cloud-map/latest/api/API_DiscoverInstances.html).
    # For private integrations, all resources must be owned by the same AWS
    # account.
    member integration_uri : ::String, "integrationUri"

    # Specifies the pass-through behavior for incoming requests based on the
    # Content-Type header in the request, and the available mapping
    # templates specified as the requestTemplates property on the
    # Integration resource. There are three valid values: WHEN_NO_MATCH,
    # WHEN_NO_TEMPLATES, and NEVER. Supported only for WebSocket APIs.
    #
    # WHEN_NO_MATCH passes the request body for unmapped content types
    # through to the integration backend without transformation.
    #
    # NEVER rejects unmapped content types with an HTTP 415 Unsupported
    # Media Type response.
    #
    # WHEN_NO_TEMPLATES allows pass-through when the integration has no
    # content types mapped to templates. However, if there is at least one
    # content type defined, unmapped content types will be rejected with the
    # same HTTP 415 Unsupported Media Type response.
    member passthrough_behavior : (AWS::ApiGatewayV2::PassthroughBehavior | ::String), "passthroughBehavior", converter: AWS::ApiGatewayV2::Converters::PassthroughBehavior

    # Specifies the format of the payload sent to an integration. Required
    # for HTTP APIs. Supported values for Lambda proxy integrations are 1.0
    # and 2.0. For all other integrations, 1.0 is the only supported value.
    # To learn more, see [Working with AWS Lambda proxy integrations for
    # HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-develop-integrations-lambda.html).
    member payload_format_version : ::String, "payloadFormatVersion"

    # For WebSocket APIs, a key-value map specifying request parameters that
    # are passed from the method request to the backend. The key is an
    # integration request parameter name and the associated value is a
    # method request parameter value or static value that must be enclosed
    # within single quotes and pre-encoded as required by the backend. The
    # method request parameter value must match the pattern of
    # method.request.{location}.{name} , where {location} is querystring,
    # path, or header; and {name} must be a valid and unique method request
    # parameter name.
    #
    # For HTTP API integrations with a specified integrationSubtype, request
    # parameters are a key-value map specifying parameters that are passed
    # to AWS_PROXY integrations. You can provide static values, or map
    # request data, stage variables, or context variables that are evaluated
    # at runtime. To learn more, see [Working with AWS service integrations
    # for HTTP
    # APIs](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-develop-integrations-aws-services.html).
    #
    # For HTTP API integrations, without a specified integrationSubtype
    # request parameters are a key-value map specifying how to transform
    # HTTP requests before sending them to backend integrations. The key
    # should follow the pattern
    # <action>:<header|querystring|path>.<location>. The action can be
    # append, overwrite or remove. For values, you can provide static
    # values, or map request data, stage variables, or context variables
    # that are evaluated at runtime. To learn more, see [Transforming API
    # requests and
    # responses](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-parameter-mapping.html).
    member request_parameters : ::Hash(::String, ::String), "requestParameters"

    # Represents a map of Velocity templates that are applied on the request
    # payload based on the value of the Content-Type header sent by the
    # client. The content type value is the key in this map, and the
    # template (as a String) is the value. Supported only for WebSocket
    # APIs.
    member request_templates : ::Hash(::String, ::String), "requestTemplates"

    # Supported only for HTTP APIs. You use response parameters to transform
    # the HTTP response from a backend integration before returning the
    # response to clients. Specify a key-value map from a selection key to
    # response parameters. The selection key must be a valid HTTP status
    # code within the range of 200-599. Response parameters are a key-value
    # map. The key must match pattern <action>:<header>.<location> or
    # overwrite.statuscode. The action can be append, overwrite or remove.
    # The value can be a static value, or map to response data, stage
    # variables, or context variables that are evaluated at runtime. To
    # learn more, see [Transforming API requests and
    # responses](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-parameter-mapping.html).
    member response_parameters : ::Hash(::String, ::Hash(::String, ::String)), "responseParameters"

    # The template selection expression for the integration. Supported only
    # for WebSocket APIs.
    member template_selection_expression : ::String, "templateSelectionExpression"

    # Custom timeout between 50 and 29,000 milliseconds for WebSocket APIs
    # and between 50 and 30,000 milliseconds for HTTP APIs. The default
    # timeout is 29 seconds for WebSocket APIs and 30 seconds for HTTP APIs.
    member timeout_in_millis : ::Int32, "timeoutInMillis"

    # The TLS configuration for a private integration. If you specify a TLS
    # configuration, private integration traffic uses the HTTPS protocol.
    # Supported only for HTTP APIs.
    member tls_config : AWS::ApiGatewayV2::TlsConfig, "tlsConfig"

    define_shape_methods
  end

  # Updates a Model.
  class UpdateModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # The content-type for the model, for example, "application/json".
    member content_type : ::String, "contentType"

    # The description of the model.
    member description : ::String, "description"

    # **Required.**
    # The model ID.
    member model_id : ::String, "ModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "ModelId"}

    # The name of the model.
    member name : ::String, "name"

    # The schema for the model. For application/json models, this should be
    # JSON schema draft 4 model.
    member schema : ::String, "schema"

    define_shape_methods
  end

  class UpdateModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content-type for the model, for example, "application/json".
    member content_type : ::String, "contentType"

    # The description of the model.
    member description : ::String, "description"

    # The model identifier.
    member model_id : ::String, "modelId"

    # The name of the model. Must be alphanumeric.
    member name : ::String, "name"

    # The schema for the model. For application/json models, this should be
    # JSON schema draft 4 model.
    member schema : ::String, "schema"

    define_shape_methods
  end

  # The request body for the patch operation.
  class UpdatePortalProductRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The description.
    member description : ::String, "description"

    # The displayName.
    member display_name : ::String, "displayName"

    # The display order.
    member display_order : AWS::ApiGatewayV2::DisplayOrder, "displayOrder"

    # **Required.**
    # The portal product identifier.
    member portal_product_id : ::String, "PortalProductId", ignore_serialize: true, required: true, http: {location: :label, wire: "PortalProductId"}

    define_shape_methods
  end

  class UpdatePortalProductResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of the portal product.
    member description : ::String, "description"

    # The display name of a portal product.
    member display_name : ::String, "displayName"

    # The display order that the portal products will appear in a portal.
    member display_order : AWS::ApiGatewayV2::DisplayOrder, "displayOrder"

    # The timestamp when the portal product was last modified.
    member last_modified : ::Time, "lastModified", converter: AWS::JSON::DateTimeStringConverter

    # The ARN of the portal product.
    member portal_product_arn : ::String, "portalProductArn"

    # The portal product identifier.
    member portal_product_id : ::String, "portalProductId"

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The request body for the patch operation.
  class UpdatePortalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The authorization of the portal.
    member authorization : AWS::ApiGatewayV2::Authorization, "authorization"

    # Represents an endpoint configuration.
    member endpoint_configuration : AWS::ApiGatewayV2::EndpointConfigurationRequest, "endpointConfiguration"

    # The ARNs of the portal products included in the portal.
    member included_portal_product_arns : ::Array(::String), "includedPortalProductArns"

    # The logo URI.
    member logo_uri : ::String, "logoUri"

    # Contains the content that is visible to portal consumers including the
    # themes, display names, and description.
    member portal_content : AWS::ApiGatewayV2::PortalContent, "portalContent"

    # **Required.**
    # The portal identifier.
    member portal_id : ::String, "PortalId", ignore_serialize: true, required: true, http: {location: :label, wire: "PortalId"}

    # The CloudWatch RUM app monitor name.
    member rum_app_monitor_name : ::String, "rumAppMonitorName"

    define_shape_methods
  end

  class UpdatePortalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The authorization for the portal.
    member authorization : AWS::ApiGatewayV2::Authorization, "authorization"

    # The endpoint configuration.
    member endpoint_configuration : AWS::ApiGatewayV2::EndpointConfigurationResponse, "endpointConfiguration"

    # The ARNs of the portal products included in the portal.
    member included_portal_product_arns : ::Array(::String), "includedPortalProductArns"

    # The timestamp when the portal was last modified.
    member last_modified : ::Time, "lastModified", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the portal was last published.
    member last_published : ::Time, "lastPublished", converter: AWS::JSON::DateTimeStringConverter

    # The description associated with the last time the portal was
    # published.
    member last_published_description : ::String, "lastPublishedDescription"

    # The ARN of the portal.
    member portal_arn : ::String, "portalArn"

    # Contains the content that is visible to portal consumers including the
    # themes, display names, and description.
    member portal_content : AWS::ApiGatewayV2::PortalContent, "portalContent"

    # The portal identifier.
    member portal_id : ::String, "portalId"

    # Represents the preview endpoint and the any possible error messages
    # during preview generation.
    member preview : AWS::ApiGatewayV2::Preview, "preview"

    # The publishStatus.
    member publish_status : (AWS::ApiGatewayV2::PublishStatus | ::String), "publishStatus", converter: AWS::ApiGatewayV2::Converters::PublishStatus

    # The CloudWatch RUM app monitor name.
    member rum_app_monitor_name : ::String, "rumAppMonitorName"

    # The status exception information.
    member status_exception : AWS::ApiGatewayV2::StatusException, "statusException"

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The request body for the patch operation.
  class UpdateProductPageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The content of the product page.
    member display_content : AWS::ApiGatewayV2::DisplayContent, "displayContent"

    # **Required.**
    # The portal product identifier.
    member portal_product_id : ::String, "PortalProductId", ignore_serialize: true, required: true, http: {location: :label, wire: "PortalProductId"}

    # **Required.**
    # The portal product identifier.
    member product_page_id : ::String, "ProductPageId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProductPageId"}

    define_shape_methods
  end

  class UpdateProductPageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content of the product page.
    member display_content : AWS::ApiGatewayV2::DisplayContent, "displayContent"

    # The timestamp when the product page was last modified.
    member last_modified : ::Time, "lastModified", converter: AWS::JSON::DateTimeStringConverter

    # The ARN of the product page.
    member product_page_arn : ::String, "productPageArn"

    # The product page identifier.
    member product_page_id : ::String, "productPageId"

    define_shape_methods
  end

  # The request body for the patch operation.
  class UpdateProductRestEndpointPageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The display content.
    member display_content : AWS::ApiGatewayV2::EndpointDisplayContent, "displayContent"

    # **Required.**
    # The portal product identifier.
    member portal_product_id : ::String, "PortalProductId", ignore_serialize: true, required: true, http: {location: :label, wire: "PortalProductId"}

    # **Required.**
    # The product REST endpoint identifier.
    member product_rest_endpoint_page_id : ::String, "ProductRestEndpointPageId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProductRestEndpointPageId"}

    # The try it state of a product REST endpoint page.
    member try_it_state : (AWS::ApiGatewayV2::TryItState | ::String), "tryItState", converter: AWS::ApiGatewayV2::Converters::TryItState

    define_shape_methods
  end

  class UpdateProductRestEndpointPageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content of the product REST endpoint page.
    member display_content : AWS::ApiGatewayV2::EndpointDisplayContentResponse, "displayContent"

    # The timestamp when the product REST endpoint page was last modified.
    member last_modified : ::Time, "lastModified", converter: AWS::JSON::DateTimeStringConverter

    # The ARN of the product REST endpoint page.
    member product_rest_endpoint_page_arn : ::String, "productRestEndpointPageArn"

    # The product REST endpoint page identifier.
    member product_rest_endpoint_page_id : ::String, "productRestEndpointPageId"

    # The REST endpoint identifier.
    member rest_endpoint_identifier : AWS::ApiGatewayV2::RestEndpointIdentifier, "restEndpointIdentifier"

    # The status.
    member status : (AWS::ApiGatewayV2::Status | ::String), "status", converter: AWS::ApiGatewayV2::Converters::Status

    # The status exception information.
    member status_exception : AWS::ApiGatewayV2::StatusException, "statusException"

    # The try it state of a product REST endpoint page.
    member try_it_state : (AWS::ApiGatewayV2::TryItState | ::String), "tryItState", converter: AWS::ApiGatewayV2::Converters::TryItState

    define_shape_methods
  end

  # Updates a Route.
  class UpdateRouteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # Specifies whether an API key is required for the route. Supported only
    # for WebSocket APIs.
    member api_key_required : ::Bool, "apiKeyRequired"

    # The authorization scopes supported by this route.
    member authorization_scopes : ::Array(::String), "authorizationScopes"

    # The authorization type for the route. For WebSocket APIs, valid values
    # are NONE for open access, AWS_IAM for using AWS IAM permissions, and
    # CUSTOM for using a Lambda authorizer For HTTP APIs, valid values are
    # NONE for open access, JWT for using JSON Web Tokens, AWS_IAM for using
    # AWS IAM permissions, and CUSTOM for using a Lambda authorizer.
    member authorization_type : (AWS::ApiGatewayV2::AuthorizationType | ::String), "authorizationType", converter: AWS::ApiGatewayV2::Converters::AuthorizationType

    # The identifier of the Authorizer resource to be associated with this
    # route. The authorizer identifier is generated by API Gateway when you
    # created the authorizer.
    member authorizer_id : ::String, "authorizerId"

    # The model selection expression for the route. Supported only for
    # WebSocket APIs.
    member model_selection_expression : ::String, "modelSelectionExpression"

    # The operation name for the route.
    member operation_name : ::String, "operationName"

    # The request models for the route. Supported only for WebSocket APIs.
    member request_models : ::Hash(::String, ::String), "requestModels"

    # The request parameters for the route. Supported only for WebSocket
    # APIs.
    member request_parameters : ::Hash(::String, AWS::ApiGatewayV2::ParameterConstraints), "requestParameters"

    # **Required.**
    # The route ID.
    member route_id : ::String, "RouteId", ignore_serialize: true, required: true, http: {location: :label, wire: "RouteId"}

    # The route key for the route.
    member route_key : ::String, "routeKey"

    # The route response selection expression for the route. Supported only
    # for WebSocket APIs.
    member route_response_selection_expression : ::String, "routeResponseSelectionExpression"

    # The target for the route.
    member target : ::String, "target"

    define_shape_methods
  end

  # Updates a RouteResponse.
  class UpdateRouteResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # The model selection expression for the route response. Supported only
    # for WebSocket APIs.
    member model_selection_expression : ::String, "modelSelectionExpression"

    # The response models for the route response.
    member response_models : ::Hash(::String, ::String), "responseModels"

    # The route response parameters.
    member response_parameters : ::Hash(::String, AWS::ApiGatewayV2::ParameterConstraints), "responseParameters"

    # **Required.**
    # The route ID.
    member route_id : ::String, "RouteId", ignore_serialize: true, required: true, http: {location: :label, wire: "RouteId"}

    # **Required.**
    # The route response ID.
    member route_response_id : ::String, "RouteResponseId", ignore_serialize: true, required: true, http: {location: :label, wire: "RouteResponseId"}

    # The route response key.
    member route_response_key : ::String, "routeResponseKey"

    define_shape_methods
  end

  class UpdateRouteResponseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Represents the model selection expression of a route response.
    # Supported only for WebSocket APIs.
    member model_selection_expression : ::String, "modelSelectionExpression"

    # Represents the response models of a route response.
    member response_models : ::Hash(::String, ::String), "responseModels"

    # Represents the response parameters of a route response.
    member response_parameters : ::Hash(::String, AWS::ApiGatewayV2::ParameterConstraints), "responseParameters"

    # Represents the identifier of a route response.
    member route_response_id : ::String, "routeResponseId"

    # Represents the route response key of a route response.
    member route_response_key : ::String, "routeResponseKey"

    define_shape_methods
  end

  class UpdateRouteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether a route is managed by API Gateway. If you created an
    # API using quick create, the $default route is managed by API Gateway.
    # You can't modify the $default route key.
    member api_gateway_managed : ::Bool, "apiGatewayManaged"

    # Specifies whether an API key is required for this route. Supported
    # only for WebSocket APIs.
    member api_key_required : ::Bool, "apiKeyRequired"

    # A list of authorization scopes configured on a route. The scopes are
    # used with a JWT authorizer to authorize the method invocation. The
    # authorization works by matching the route scopes against the scopes
    # parsed from the access token in the incoming request. The method
    # invocation is authorized if any route scope matches a claimed scope in
    # the access token. Otherwise, the invocation is not authorized. When
    # the route scope is configured, the client must provide an access token
    # instead of an identity token for authorization purposes.
    member authorization_scopes : ::Array(::String), "authorizationScopes"

    # The authorization type for the route. For WebSocket APIs, valid values
    # are NONE for open access, AWS_IAM for using AWS IAM permissions, and
    # CUSTOM for using a Lambda authorizer For HTTP APIs, valid values are
    # NONE for open access, JWT for using JSON Web Tokens, AWS_IAM for using
    # AWS IAM permissions, and CUSTOM for using a Lambda authorizer.
    member authorization_type : (AWS::ApiGatewayV2::AuthorizationType | ::String), "authorizationType", converter: AWS::ApiGatewayV2::Converters::AuthorizationType

    # The identifier of the Authorizer resource to be associated with this
    # route. The authorizer identifier is generated by API Gateway when you
    # created the authorizer.
    member authorizer_id : ::String, "authorizerId"

    # The model selection expression for the route. Supported only for
    # WebSocket APIs.
    member model_selection_expression : ::String, "modelSelectionExpression"

    # The operation name for the route.
    member operation_name : ::String, "operationName"

    # The request models for the route. Supported only for WebSocket APIs.
    member request_models : ::Hash(::String, ::String), "requestModels"

    # The request parameters for the route. Supported only for WebSocket
    # APIs.
    member request_parameters : ::Hash(::String, AWS::ApiGatewayV2::ParameterConstraints), "requestParameters"

    # The route ID.
    member route_id : ::String, "routeId"

    # The route key for the route.
    member route_key : ::String, "routeKey"

    # The route response selection expression for the route. Supported only
    # for WebSocket APIs.
    member route_response_selection_expression : ::String, "routeResponseSelectionExpression"

    # The target for the route.
    member target : ::String, "target"

    define_shape_methods
  end

  # Updates a Stage.
  class UpdateStageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Settings for logging access in this stage.
    member access_log_settings : AWS::ApiGatewayV2::AccessLogSettings, "accessLogSettings"

    # **Required.**
    # The API identifier.
    member api_id : ::String, "ApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiId"}

    # Specifies whether updates to an API automatically trigger a new
    # deployment. The default value is false.
    member auto_deploy : ::Bool, "autoDeploy"

    # The identifier of a client certificate for a Stage.
    member client_certificate_id : ::String, "clientCertificateId"

    # The default route settings for the stage.
    member default_route_settings : AWS::ApiGatewayV2::RouteSettings, "defaultRouteSettings"

    # The deployment identifier for the API stage. Can't be updated if
    # autoDeploy is enabled.
    member deployment_id : ::String, "deploymentId"

    # The description for the API stage.
    member description : ::String, "description"

    # Route settings for the stage.
    member route_settings : ::Hash(::String, AWS::ApiGatewayV2::RouteSettings), "routeSettings"

    # **Required.**
    # The stage name. Stage names can contain only alphanumeric characters,
    # hyphens, and underscores, or be $default. Maximum length is 128
    # characters.
    member stage_name : ::String, "StageName", ignore_serialize: true, required: true, http: {location: :label, wire: "StageName"}

    # A map that defines the stage variables for a Stage. Variable names can
    # have alphanumeric and underscore characters, and the values must match
    # [A-Za-z0-9-._~:/?#&=,]+.
    member stage_variables : ::Hash(::String, ::String), "stageVariables"

    define_shape_methods
  end

  class UpdateStageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Settings for logging access in this stage.
    member access_log_settings : AWS::ApiGatewayV2::AccessLogSettings, "accessLogSettings"

    # Specifies whether a stage is managed by API Gateway. If you created an
    # API using quick create, the $default stage is managed by API Gateway.
    # You can't modify the $default stage.
    member api_gateway_managed : ::Bool, "apiGatewayManaged"

    # Specifies whether updates to an API automatically trigger a new
    # deployment. The default value is false.
    member auto_deploy : ::Bool, "autoDeploy"

    # The identifier of a client certificate for a Stage. Supported only for
    # WebSocket APIs.
    member client_certificate_id : ::String, "clientCertificateId"

    # The timestamp when the stage was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter

    # Default route settings for the stage.
    member default_route_settings : AWS::ApiGatewayV2::RouteSettings, "defaultRouteSettings"

    # The identifier of the Deployment that the Stage is associated with.
    # Can't be updated if autoDeploy is enabled.
    member deployment_id : ::String, "deploymentId"

    # The description of the stage.
    member description : ::String, "description"

    # Describes the status of the last deployment of a stage. Supported only
    # for stages with autoDeploy enabled.
    member last_deployment_status_message : ::String, "lastDeploymentStatusMessage"

    # The timestamp when the stage was last updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::DateTimeStringConverter

    # Route settings for the stage, by routeKey.
    member route_settings : ::Hash(::String, AWS::ApiGatewayV2::RouteSettings), "routeSettings"

    # The name of the stage.
    member stage_name : ::String, "stageName"

    # A map that defines the stage variables for a stage resource. Variable
    # names can have alphanumeric and underscore characters, and the values
    # must match [A-Za-z0-9-._~:/?#&=,]+.
    member stage_variables : ::Hash(::String, ::String), "stageVariables"

    # The collection of tags. Each tag element is associated with a given
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Updates a VPC link.
  class UpdateVpcLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the VPC link.
    member name : ::String, "name"

    # **Required.**
    # The ID of the VPC link.
    member vpc_link_id : ::String, "VpcLinkId", ignore_serialize: true, required: true, http: {location: :label, wire: "VpcLinkId"}

    define_shape_methods
  end

  class UpdateVpcLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp when the VPC link was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter

    # The name of the VPC link.
    member name : ::String, "name"

    # A list of security group IDs for the VPC link.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # A list of subnet IDs to include in the VPC link.
    member subnet_ids : ::Array(::String), "subnetIds"

    # Tags for the VPC link.
    member tags : ::Hash(::String, ::String), "tags"

    # The ID of the VPC link.
    member vpc_link_id : ::String, "vpcLinkId"

    # The status of the VPC link.
    member vpc_link_status : (AWS::ApiGatewayV2::VpcLinkStatus | ::String), "vpcLinkStatus", converter: AWS::ApiGatewayV2::Converters::VpcLinkStatus

    # A message summarizing the cause of the status of the VPC link.
    member vpc_link_status_message : ::String, "vpcLinkStatusMessage"

    # The version of the VPC link.
    member vpc_link_version : (AWS::ApiGatewayV2::VpcLinkVersion | ::String), "vpcLinkVersion", converter: AWS::ApiGatewayV2::Converters::VpcLinkVersion

    define_shape_methods
  end

  # Represents a VPC link.
  class VpcLink
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp when the VPC link was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter

    # **Required.**
    # The name of the VPC link.
    member name : ::String, "name", required: true

    # **Required.**
    # A list of security group IDs for the VPC link.
    member security_group_ids : ::Array(::String), "securityGroupIds", required: true

    # **Required.**
    # A list of subnet IDs to include in the VPC link.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # Tags for the VPC link.
    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    # The ID of the VPC link.
    member vpc_link_id : ::String, "vpcLinkId", required: true

    # The status of the VPC link.
    member vpc_link_status : (AWS::ApiGatewayV2::VpcLinkStatus | ::String), "vpcLinkStatus", converter: AWS::ApiGatewayV2::Converters::VpcLinkStatus

    # A message summarizing the cause of the status of the VPC link.
    member vpc_link_status_message : ::String, "vpcLinkStatusMessage"

    # The version of the VPC link.
    member vpc_link_version : (AWS::ApiGatewayV2::VpcLinkVersion | ::String), "vpcLinkVersion", converter: AWS::ApiGatewayV2::Converters::VpcLinkVersion

    define_shape_methods
  end

  # The status of the VPC link.
  ::AWS::Core.define_aws_enum(::AWS::ApiGatewayV2::VpcLinkStatus, VpcLinkStatus,
    {Pending, "PENDING", ""},
    {Available, "AVAILABLE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
    {Inactive, "INACTIVE", ""},
  )

  # The version of the VPC link.
  ::AWS::Core.define_aws_enum(::AWS::ApiGatewayV2::VpcLinkVersion, VpcLinkVersion,
    {V2, "V2", ""},
  )
end
