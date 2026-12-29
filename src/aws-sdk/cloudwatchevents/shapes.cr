require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CloudWatchEvents
  class ActivateEventSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the partner event source to activate.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # Contains details about an API destination.
  class ApiDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the API destination.
    member api_destination_arn : ::String, "ApiDestinationArn"

    # The name of the API destination.
    member name : ::String, "Name"

    # The state of the API destination.
    member api_destination_state : (AWS::CloudWatchEvents::ApiDestinationState | ::String), "ApiDestinationState", converter: AWS::CloudWatchEvents::Converters::ApiDestinationState

    # The ARN of the connection specified for the API destination.
    member connection_arn : ::String, "ConnectionArn"

    # The URL to the endpoint for the API destination.
    member invocation_endpoint : ::String, "InvocationEndpoint"

    # The method to use to connect to the HTTP endpoint.
    member http_method : (AWS::CloudWatchEvents::ApiDestinationHttpMethod | ::String), "HttpMethod", converter: AWS::CloudWatchEvents::Converters::ApiDestinationHttpMethod

    # The maximum number of invocations per second to send to the HTTP
    # endpoint.
    member invocation_rate_limit_per_second : ::Int32, "InvocationRateLimitPerSecond"

    # A time stamp for the time that the API destination was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # A time stamp for the time that the API destination was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchEvents::ApiDestinationHttpMethod, ApiDestinationHttpMethod,
    {Post, "POST", ""},
    {Get, "GET", ""},
    {Head, "HEAD", ""},
    {Options, "OPTIONS", ""},
    {Put, "PUT", ""},
    {Patch, "PATCH", ""},
    {Delete, "DELETE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchEvents::ApiDestinationState, ApiDestinationState,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  # An `Archive` object that contains details about an archive.
  class Archive
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the archive.
    member archive_name : ::String, "ArchiveName"

    # The ARN of the event bus associated with the archive. Only events from
    # this event bus are sent to the archive.
    member event_source_arn : ::String, "EventSourceArn"

    # The current state of the archive.
    member state : (AWS::CloudWatchEvents::ArchiveState | ::String), "State", converter: AWS::CloudWatchEvents::Converters::ArchiveState

    # A description for the reason that the archive is in the current state.
    member state_reason : ::String, "StateReason"

    # The number of days to retain events in the archive before they are
    # deleted.
    member retention_days : ::Int32, "RetentionDays"

    # The size of the archive, in bytes.
    member size_bytes : ::Int64, "SizeBytes", default: 0_i64

    # The number of events in the archive.
    member event_count : ::Int64, "EventCount", default: 0_i64

    # The time stamp for the time that the archive was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchEvents::ArchiveState, ArchiveState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
    {Creating, "CREATING", ""},
    {Updating, "UPDATING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchEvents::AssignPublicIp, AssignPublicIp,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # This structure specifies the VPC subnets and security groups for the
  # task, and whether a public IP address is to be used. This structure is
  # relevant only for ECS tasks that use the `awsvpc` network mode.
  class AwsVpcConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the subnets associated with the task. These subnets must all
    # be in the same VPC. You can specify as many as 16 subnets.
    member subnets : ::Array(::String), "Subnets", required: true

    # Specifies the security groups associated with the task. These security
    # groups must all be in the same VPC. You can specify as many as five
    # security groups. If you do not specify a security group, the default
    # security group for the VPC is used.
    member security_groups : ::Array(::String), "SecurityGroups"

    # Specifies whether the task's elastic network interface receives a
    # public IP address. You can specify `ENABLED` only when `LaunchType` in
    # `EcsParameters` is set to `FARGATE`.
    member assign_public_ip : (AWS::CloudWatchEvents::AssignPublicIp | ::String), "AssignPublicIp", converter: AWS::CloudWatchEvents::Converters::AssignPublicIp

    define_shape_methods
  end

  # The array properties for the submitted job, such as the size of the
  # array. The array size can be between 2 and 10,000. If you specify array
  # properties for a job, it becomes an array job. This parameter is used
  # only if the target is an Batch job.
  class BatchArrayProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The size of the array, if this is an array batch job. Valid values are
    # integers between 2 and 10,000.
    member size : ::Int32, "Size", default: 0

    define_shape_methods
  end

  # The custom parameters to be used when the target is an Batch job.
  class BatchParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or name of the job definition to use if the event target is an
    # Batch job. This job definition must already exist.
    member job_definition : ::String, "JobDefinition", required: true

    # **Required.**
    # The name to use for this execution of the job, if the target is an
    # Batch job.
    member job_name : ::String, "JobName", required: true

    # The array properties for the submitted job, such as the size of the
    # array. The array size can be between 2 and 10,000. If you specify
    # array properties for a job, it becomes an array job. This parameter is
    # used only if the target is an Batch job.
    member array_properties : AWS::CloudWatchEvents::BatchArrayProperties, "ArrayProperties"

    # The retry strategy to use for failed jobs, if the target is an Batch
    # job. The retry strategy is the number of times to retry the failed job
    # execution. Valid values are 1–10. When you specify a retry strategy
    # here, it overrides the retry strategy defined in the job definition.
    member retry_strategy : AWS::CloudWatchEvents::BatchRetryStrategy, "RetryStrategy"

    define_shape_methods
  end

  # The retry strategy to use for failed jobs, if the target is an Batch
  # job. If you specify a retry strategy here, it overrides the retry
  # strategy defined in the job definition.
  class BatchRetryStrategy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of times to attempt to retry, if the job fails. Valid
    # values are 1–10.
    member attempts : ::Int32, "Attempts", default: 0

    define_shape_methods
  end

  class CancelReplayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the replay to cancel.
    member replay_name : ::String, "ReplayName", required: true

    define_shape_methods
  end

  class CancelReplayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the replay to cancel.
    member replay_arn : ::String, "ReplayArn"

    # The current state of the replay.
    member state : (AWS::CloudWatchEvents::ReplayState | ::String), "State", converter: AWS::CloudWatchEvents::Converters::ReplayState

    # The reason that the replay is in the current state.
    member state_reason : ::String, "StateReason"

    define_shape_methods
  end

  # The details of a capacity provider strategy. To learn more, see
  # [CapacityProviderStrategyItem](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_CapacityProviderStrategyItem.html)
  # in the Amazon ECS API Reference.
  class CapacityProviderStrategyItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The short name of the capacity provider.
    member capacity_provider : ::String, "capacityProvider", required: true

    # The weight value designates the relative percentage of the total
    # number of tasks launched that should use the specified capacity
    # provider. The weight value is taken into consideration after the base
    # value, if defined, is satisfied.
    member weight : ::Int32, "weight", default: 0

    # The base value designates how many tasks, at a minimum, to run on the
    # specified capacity provider. Only one capacity provider in a capacity
    # provider strategy can have a base defined. If no value is specified,
    # the default value of 0 is used.
    member base : ::Int32, "base", default: 0

    define_shape_methods
  end

  struct ConcurrentModificationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # There is concurrent modification on a rule, target, archive, or replay.
  class ConcurrentModificationException < ServiceError
    json_error ConcurrentModificationExceptionPayload, message: message, message_key: "message"
  end

  # A JSON string which you can use to limit the event bus permissions you
  # are granting to only accounts that fulfill the condition. Currently, the
  # only supported condition is membership in a certain Amazon Web Services
  # organization. The string must contain `Type`, `Key`, and `Value` fields.
  # The `Value` field specifies the ID of the Amazon Web Services
  # organization. Following is an example value for `Condition`:
  #
  # `'{"Type" : "StringEquals", "Key": "aws:PrincipalOrgID", "Value":
  # "o-1234567890"}'`
  class Condition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the type of condition. Currently the only supported value is
    # `StringEquals`.
    member type_ : ::String, "Type", required: true

    # **Required.**
    # Specifies the key for the condition. Currently the only supported key
    # is `aws:PrincipalOrgID`.
    member key : ::String, "Key", required: true

    # **Required.**
    # Specifies the value for the key. Currently, this must be the ID of the
    # organization.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # Contains information about a connection.
  class Connection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the connection.
    member connection_arn : ::String, "ConnectionArn"

    # The name of the connection.
    member name : ::String, "Name"

    # The state of the connection.
    member connection_state : (AWS::CloudWatchEvents::ConnectionState | ::String), "ConnectionState", converter: AWS::CloudWatchEvents::Converters::ConnectionState

    # The reason that the connection is in the connection state.
    member state_reason : ::String, "StateReason"

    # The authorization type specified for the connection.
    member authorization_type : (AWS::CloudWatchEvents::ConnectionAuthorizationType | ::String), "AuthorizationType", converter: AWS::CloudWatchEvents::Converters::ConnectionAuthorizationType

    # A time stamp for the time that the connection was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # A time stamp for the time that the connection was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # A time stamp for the time that the connection was last authorized.
    member last_authorized_time : ::Time, "LastAuthorizedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains the authorization parameters for the connection if API Key is
  # specified as the authorization type.
  class ConnectionApiKeyAuthResponseParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the header to use for the `APIKeyValue` used for
    # authorization.
    member api_key_name : ::String, "ApiKeyName"

    define_shape_methods
  end

  # Contains the authorization parameters to use for the connection.
  class ConnectionAuthResponseParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The authorization parameters for Basic authorization.
    member basic_auth_parameters : AWS::CloudWatchEvents::ConnectionBasicAuthResponseParameters, "BasicAuthParameters"

    # The OAuth parameters to use for authorization.
    member o_auth_parameters : AWS::CloudWatchEvents::ConnectionOAuthResponseParameters, "OAuthParameters"

    # The API Key parameters to use for authorization.
    member api_key_auth_parameters : AWS::CloudWatchEvents::ConnectionApiKeyAuthResponseParameters, "ApiKeyAuthParameters"

    # Additional parameters for the connection that are passed through with
    # every invocation to the HTTP endpoint.
    member invocation_http_parameters : AWS::CloudWatchEvents::ConnectionHttpParameters, "InvocationHttpParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " basic_auth_parameters="
      @basic_auth_parameters.inspect(io)
      io << ", o_auth_parameters="
      io << "[REDACTED]"
      io << ", api_key_auth_parameters="
      @api_key_auth_parameters.inspect(io)
      io << ", invocation_http_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchEvents::ConnectionAuthorizationType, ConnectionAuthorizationType,
    {Basic, "BASIC", ""},
    {OauthClientCredentials, "OAUTH_CLIENT_CREDENTIALS", ""},
    {ApiKey, "API_KEY", ""},
  )

  # Contains the authorization parameters for the connection if Basic is
  # specified as the authorization type.
  class ConnectionBasicAuthResponseParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user name to use for Basic authorization.
    member username : ::String, "Username"

    define_shape_methods
  end

  # Additional parameter included in the body. You can include up to 100
  # additional body parameters per request. An event payload cannot exceed
  # 64 KB.
  class ConnectionBodyParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key for the parameter.
    member key : ::String, "Key"

    # The value associated with the key.
    member value : ::String, "Value"

    # Specified whether the value is secret.
    member is_value_secret : ::Bool, "IsValueSecret", default: false

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      @key.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ", is_value_secret="
      @is_value_secret.inspect(io)
      io << ">"
    end
  end

  # Additional parameter included in the header. You can include up to 100
  # additional header parameters per request. An event payload cannot exceed
  # 64 KB.
  class ConnectionHeaderParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key for the parameter.
    member key : ::String, "Key"

    # The value associated with the key.
    member value : ::String, "Value"

    # Specified whether the value is a secret.
    member is_value_secret : ::Bool, "IsValueSecret", default: false

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      @key.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ", is_value_secret="
      @is_value_secret.inspect(io)
      io << ">"
    end
  end

  # Contains additional parameters for the connection.
  class ConnectionHttpParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains additional header parameters for the connection.
    member header_parameters : ::Array(AWS::CloudWatchEvents::ConnectionHeaderParameter), "HeaderParameters"

    # Contains additional query string parameters for the connection.
    member query_string_parameters : ::Array(AWS::CloudWatchEvents::ConnectionQueryStringParameter), "QueryStringParameters"

    # Contains additional body string parameters for the connection.
    member body_parameters : ::Array(AWS::CloudWatchEvents::ConnectionBodyParameter), "BodyParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " header_parameters="
      io << "[REDACTED]"
      io << ", query_string_parameters="
      io << "[REDACTED]"
      io << ", body_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the client response parameters for the connection when OAuth is
  # specified as the authorization type.
  class ConnectionOAuthClientResponseParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The client ID associated with the response to the connection request.
    member client_id : ::String, "ClientID"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchEvents::ConnectionOAuthHttpMethod, ConnectionOAuthHttpMethod,
    {Get, "GET", ""},
    {Post, "POST", ""},
    {Put, "PUT", ""},
  )

  # Contains the response parameters when OAuth is specified as the
  # authorization type.
  class ConnectionOAuthResponseParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A `ConnectionOAuthClientResponseParameters` object that contains
    # details about the client parameters returned when OAuth is specified
    # as the authorization type.
    member client_parameters : AWS::CloudWatchEvents::ConnectionOAuthClientResponseParameters, "ClientParameters"

    # The URL to the HTTP endpoint that authorized the request.
    member authorization_endpoint : ::String, "AuthorizationEndpoint"

    # The method used to connect to the HTTP endpoint.
    member http_method : (AWS::CloudWatchEvents::ConnectionOAuthHttpMethod | ::String), "HttpMethod", converter: AWS::CloudWatchEvents::Converters::ConnectionOAuthHttpMethod

    # The additional HTTP parameters used for the OAuth authorization
    # request.
    member o_auth_http_parameters : AWS::CloudWatchEvents::ConnectionHttpParameters, "OAuthHttpParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_parameters="
      @client_parameters.inspect(io)
      io << ", authorization_endpoint="
      @authorization_endpoint.inspect(io)
      io << ", http_method="
      @http_method.inspect(io)
      io << ", o_auth_http_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Additional query string parameter for the connection. You can include up
  # to 100 additional query string parameters per request. Each additional
  # parameter counts towards the event payload size, which cannot exceed 64
  # KB.
  class ConnectionQueryStringParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key for a query string parameter.
    member key : ::String, "Key"

    # The value associated with the key for the query string parameter.
    member value : ::String, "Value"

    # Specifies whether the value is secret.
    member is_value_secret : ::Bool, "IsValueSecret", default: false

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      @key.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ", is_value_secret="
      @is_value_secret.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchEvents::ConnectionState, ConnectionState,
    {Creating, "CREATING", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Authorized, "AUTHORIZED", ""},
    {Deauthorized, "DEAUTHORIZED", ""},
    {Authorizing, "AUTHORIZING", ""},
    {Deauthorizing, "DEAUTHORIZING", ""},
  )

  class CreateApiDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the API destination to create.
    member name : ::String, "Name", required: true

    # A description for the API destination to create.
    member description : ::String, "Description"

    # **Required.**
    # The ARN of the connection to use for the API destination. The
    # destination endpoint must support the authorization type specified for
    # the connection.
    member connection_arn : ::String, "ConnectionArn", required: true

    # **Required.**
    # The URL to the HTTP invocation endpoint for the API destination.
    member invocation_endpoint : ::String, "InvocationEndpoint", required: true

    # **Required.**
    # The method to use for the request to the HTTP invocation endpoint.
    member http_method : (AWS::CloudWatchEvents::ApiDestinationHttpMethod | ::String), "HttpMethod", converter: AWS::CloudWatchEvents::Converters::ApiDestinationHttpMethod, required: true

    # The maximum number of requests per second to send to the HTTP
    # invocation endpoint.
    member invocation_rate_limit_per_second : ::Int32, "InvocationRateLimitPerSecond"

    define_shape_methods
  end

  class CreateApiDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the API destination that was created by the request.
    member api_destination_arn : ::String, "ApiDestinationArn"

    # The state of the API destination that was created by the request.
    member api_destination_state : (AWS::CloudWatchEvents::ApiDestinationState | ::String), "ApiDestinationState", converter: AWS::CloudWatchEvents::Converters::ApiDestinationState

    # A time stamp indicating the time that the API destination was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # A time stamp indicating the time that the API destination was last
    # modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreateArchiveRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the archive to create.
    member archive_name : ::String, "ArchiveName", required: true

    # **Required.**
    # The ARN of the event bus that sends events to the archive.
    member event_source_arn : ::String, "EventSourceArn", required: true

    # A description for the archive.
    member description : ::String, "Description"

    # An event pattern to use to filter events sent to the archive.
    member event_pattern : ::String, "EventPattern"

    # The number of days to retain events for. Default value is 0. If set to
    # 0, events are retained indefinitely
    member retention_days : ::Int32, "RetentionDays"

    define_shape_methods
  end

  class CreateArchiveResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the archive that was created.
    member archive_arn : ::String, "ArchiveArn"

    # The state of the archive that was created.
    member state : (AWS::CloudWatchEvents::ArchiveState | ::String), "State", converter: AWS::CloudWatchEvents::Converters::ArchiveState

    # The reason that the archive is in the state.
    member state_reason : ::String, "StateReason"

    # The time at which the archive was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains the API key authorization parameters for the connection.
  class CreateConnectionApiKeyAuthRequestParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the API key to use for authorization.
    member api_key_name : ::String, "ApiKeyName", required: true

    # **Required.**
    # The value for the API key to use for authorization.
    member api_key_value : ::String, "ApiKeyValue", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " api_key_name="
      @api_key_name.inspect(io)
      io << ", api_key_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the authorization parameters for the connection.
  class CreateConnectionAuthRequestParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A `CreateConnectionBasicAuthRequestParameters` object that contains
    # the Basic authorization parameters to use for the connection.
    member basic_auth_parameters : AWS::CloudWatchEvents::CreateConnectionBasicAuthRequestParameters, "BasicAuthParameters"

    # A `CreateConnectionOAuthRequestParameters` object that contains the
    # OAuth authorization parameters to use for the connection.
    member o_auth_parameters : AWS::CloudWatchEvents::CreateConnectionOAuthRequestParameters, "OAuthParameters"

    # A `CreateConnectionApiKeyAuthRequestParameters` object that contains
    # the API key authorization parameters to use for the connection.
    member api_key_auth_parameters : AWS::CloudWatchEvents::CreateConnectionApiKeyAuthRequestParameters, "ApiKeyAuthParameters"

    # A `ConnectionHttpParameters` object that contains the API key
    # authorization parameters to use for the connection. Note that if you
    # include additional parameters for the target of a rule via
    # `HttpParameters`, including query strings, the parameters added for
    # the connection take precedence.
    member invocation_http_parameters : AWS::CloudWatchEvents::ConnectionHttpParameters, "InvocationHttpParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " basic_auth_parameters="
      io << "[REDACTED]"
      io << ", o_auth_parameters="
      io << "[REDACTED]"
      io << ", api_key_auth_parameters="
      io << "[REDACTED]"
      io << ", invocation_http_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the Basic authorization parameters to use for the connection.
  class CreateConnectionBasicAuthRequestParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The user name to use for Basic authorization.
    member username : ::String, "Username", required: true

    # **Required.**
    # The password associated with the user name to use for Basic
    # authorization.
    member password : ::String, "Password", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username="
      @username.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the Basic authorization parameters to use for the connection.
  class CreateConnectionOAuthClientRequestParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The client ID to use for OAuth authorization for the connection.
    member client_id : ::String, "ClientID", required: true

    # **Required.**
    # The client secret associated with the client ID to use for OAuth
    # authorization for the connection.
    member client_secret : ::String, "ClientSecret", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      @client_id.inspect(io)
      io << ", client_secret="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the OAuth authorization parameters to use for the connection.
  class CreateConnectionOAuthRequestParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A `CreateConnectionOAuthClientRequestParameters` object that contains
    # the client parameters for OAuth authorization.
    member client_parameters : AWS::CloudWatchEvents::CreateConnectionOAuthClientRequestParameters, "ClientParameters", required: true

    # **Required.**
    # The URL to the authorization endpoint when OAuth is specified as the
    # authorization type.
    member authorization_endpoint : ::String, "AuthorizationEndpoint", required: true

    # **Required.**
    # The method to use for the authorization request.
    member http_method : (AWS::CloudWatchEvents::ConnectionOAuthHttpMethod | ::String), "HttpMethod", converter: AWS::CloudWatchEvents::Converters::ConnectionOAuthHttpMethod, required: true

    # A `ConnectionHttpParameters` object that contains details about the
    # additional parameters to use for the connection.
    member o_auth_http_parameters : AWS::CloudWatchEvents::ConnectionHttpParameters, "OAuthHttpParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_parameters="
      io << "[REDACTED]"
      io << ", authorization_endpoint="
      @authorization_endpoint.inspect(io)
      io << ", http_method="
      @http_method.inspect(io)
      io << ", o_auth_http_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the connection to create.
    member name : ::String, "Name", required: true

    # A description for the connection to create.
    member description : ::String, "Description"

    # **Required.**
    # The type of authorization to use for the connection.
    member authorization_type : (AWS::CloudWatchEvents::ConnectionAuthorizationType | ::String), "AuthorizationType", converter: AWS::CloudWatchEvents::Converters::ConnectionAuthorizationType, required: true

    # **Required.**
    # A `CreateConnectionAuthRequestParameters` object that contains the
    # authorization parameters to use to authorize with the endpoint.
    member auth_parameters : AWS::CloudWatchEvents::CreateConnectionAuthRequestParameters, "AuthParameters", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", authorization_type="
      @authorization_type.inspect(io)
      io << ", auth_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the connection that was created by the request.
    member connection_arn : ::String, "ConnectionArn"

    # The state of the connection that was created by the request.
    member connection_state : (AWS::CloudWatchEvents::ConnectionState | ::String), "ConnectionState", converter: AWS::CloudWatchEvents::Converters::ConnectionState

    # A time stamp for the time that the connection was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # A time stamp for the time that the connection was last updated.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreateEventBusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the new event bus.
    #
    # Event bus names cannot contain the / character. You can't use the name
    # `default` for a custom event bus, as this name is already used for
    # your account's default event bus.
    #
    # If this is a partner event bus, the name must exactly match the name
    # of the partner event source that this event bus is matched to.
    member name : ::String, "Name", required: true

    # If you are creating a partner event bus, this specifies the partner
    # event source that the new event bus will be matched with.
    member event_source_name : ::String, "EventSourceName"

    # Tags to associate with the event bus.
    member tags : ::Array(AWS::CloudWatchEvents::Tag), "Tags"

    define_shape_methods
  end

  class CreateEventBusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the new event bus.
    member event_bus_arn : ::String, "EventBusArn"

    define_shape_methods
  end

  class CreatePartnerEventSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the partner event source. This name must be unique and
    # must be in the format `partner_name/event_namespace/event_name`. The
    # Amazon Web Services account that wants to use this partner event
    # source must create a partner event bus with a name that matches the
    # name of the partner event source.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Web Services account ID that is permitted to create a
    # matching partner event bus for this partner event source.
    member account : ::String, "Account", required: true

    define_shape_methods
  end

  class CreatePartnerEventSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the partner event source.
    member event_source_arn : ::String, "EventSourceArn"

    define_shape_methods
  end

  class DeactivateEventSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the partner event source to deactivate.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # A `DeadLetterConfig` object that contains information about a
  # dead-letter queue configuration.
  class DeadLetterConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the SQS queue specified as the target for the dead-letter
    # queue.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class DeauthorizeConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the connection to remove authorization from.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeauthorizeConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the connection that authorization was removed from.
    member connection_arn : ::String, "ConnectionArn"

    # The state of the connection.
    member connection_state : (AWS::CloudWatchEvents::ConnectionState | ::String), "ConnectionState", converter: AWS::CloudWatchEvents::Converters::ConnectionState

    # A time stamp for the time that the connection was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # A time stamp for the time that the connection was last updated.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # A time stamp for the time that the connection was last authorized.
    member last_authorized_time : ::Time, "LastAuthorizedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DeleteApiDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the destination to delete.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteApiDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteArchiveRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the archive to delete.
    member archive_name : ::String, "ArchiveName", required: true

    define_shape_methods
  end

  class DeleteArchiveResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the connection to delete.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the connection that was deleted.
    member connection_arn : ::String, "ConnectionArn"

    # The state of the connection before it was deleted.
    member connection_state : (AWS::CloudWatchEvents::ConnectionState | ::String), "ConnectionState", converter: AWS::CloudWatchEvents::Converters::ConnectionState

    # A time stamp for the time that the connection was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # A time stamp for the time that the connection was last modified before
    # it was deleted.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # A time stamp for the time that the connection was last authorized
    # before it wa deleted.
    member last_authorized_time : ::Time, "LastAuthorizedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DeleteEventBusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the event bus to delete.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeletePartnerEventSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the event source to delete.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Web Services account ID of the Amazon Web Services customer
    # that the event source was created for.
    member account : ::String, "Account", required: true

    define_shape_methods
  end

  class DeleteRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the rule.
    member name : ::String, "Name", required: true

    # The name or ARN of the event bus associated with the rule. If you omit
    # this, the default event bus is used.
    member event_bus_name : ::String, "EventBusName"

    # If this is a managed rule, created by an Amazon Web Services service
    # on your behalf, you must specify `Force` as `True` to delete the rule.
    # This parameter is ignored for rules that are not managed rules. You
    # can check whether a rule is a managed rule by using `DescribeRule` or
    # `ListRules` and checking the `ManagedBy` field of the response.
    member force : ::Bool, "Force"

    define_shape_methods
  end

  class DescribeApiDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the API destination to retrieve.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DescribeApiDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the API destination retrieved.
    member api_destination_arn : ::String, "ApiDestinationArn"

    # The name of the API destination retrieved.
    member name : ::String, "Name"

    # The description for the API destination retrieved.
    member description : ::String, "Description"

    # The state of the API destination retrieved.
    member api_destination_state : (AWS::CloudWatchEvents::ApiDestinationState | ::String), "ApiDestinationState", converter: AWS::CloudWatchEvents::Converters::ApiDestinationState

    # The ARN of the connection specified for the API destination retrieved.
    member connection_arn : ::String, "ConnectionArn"

    # The URL to use to connect to the HTTP endpoint.
    member invocation_endpoint : ::String, "InvocationEndpoint"

    # The method to use to connect to the HTTP endpoint.
    member http_method : (AWS::CloudWatchEvents::ApiDestinationHttpMethod | ::String), "HttpMethod", converter: AWS::CloudWatchEvents::Converters::ApiDestinationHttpMethod

    # The maximum number of invocations per second to specified for the API
    # destination. Note that if you set the invocation rate maximum to a
    # value lower the rate necessary to send all events received on to the
    # destination HTTP endpoint, some events may not be delivered within the
    # 24-hour retry window. If you plan to set the rate lower than the rate
    # necessary to deliver all events, consider using a dead-letter queue to
    # catch events that are not delivered within 24 hours.
    member invocation_rate_limit_per_second : ::Int32, "InvocationRateLimitPerSecond"

    # A time stamp for the time that the API destination was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # A time stamp for the time that the API destination was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeArchiveRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the archive to retrieve.
    member archive_name : ::String, "ArchiveName", required: true

    define_shape_methods
  end

  class DescribeArchiveResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the archive.
    member archive_arn : ::String, "ArchiveArn"

    # The name of the archive.
    member archive_name : ::String, "ArchiveName"

    # The ARN of the event source associated with the archive.
    member event_source_arn : ::String, "EventSourceArn"

    # The description of the archive.
    member description : ::String, "Description"

    # The event pattern used to filter events sent to the archive.
    member event_pattern : ::String, "EventPattern"

    # The state of the archive.
    member state : (AWS::CloudWatchEvents::ArchiveState | ::String), "State", converter: AWS::CloudWatchEvents::Converters::ArchiveState

    # The reason that the archive is in the state.
    member state_reason : ::String, "StateReason"

    # The number of days to retain events for in the archive.
    member retention_days : ::Int32, "RetentionDays"

    # The size of the archive in bytes.
    member size_bytes : ::Int64, "SizeBytes", default: 0_i64

    # The number of events in the archive.
    member event_count : ::Int64, "EventCount", default: 0_i64

    # The time at which the archive was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the connection to retrieve.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DescribeConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the connection retrieved.
    member connection_arn : ::String, "ConnectionArn"

    # The name of the connection retrieved.
    member name : ::String, "Name"

    # The description for the connection retrieved.
    member description : ::String, "Description"

    # The state of the connection retrieved.
    member connection_state : (AWS::CloudWatchEvents::ConnectionState | ::String), "ConnectionState", converter: AWS::CloudWatchEvents::Converters::ConnectionState

    # The reason that the connection is in the current connection state.
    member state_reason : ::String, "StateReason"

    # The type of authorization specified for the connection.
    member authorization_type : (AWS::CloudWatchEvents::ConnectionAuthorizationType | ::String), "AuthorizationType", converter: AWS::CloudWatchEvents::Converters::ConnectionAuthorizationType

    # The ARN of the secret created from the authorization parameters
    # specified for the connection.
    member secret_arn : ::String, "SecretArn"

    # The parameters to use for authorization for the connection.
    member auth_parameters : AWS::CloudWatchEvents::ConnectionAuthResponseParameters, "AuthParameters"

    # A time stamp for the time that the connection was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # A time stamp for the time that the connection was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # A time stamp for the time that the connection was last authorized.
    member last_authorized_time : ::Time, "LastAuthorizedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connection_arn="
      @connection_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", connection_state="
      @connection_state.inspect(io)
      io << ", state_reason="
      @state_reason.inspect(io)
      io << ", authorization_type="
      @authorization_type.inspect(io)
      io << ", secret_arn="
      @secret_arn.inspect(io)
      io << ", auth_parameters="
      io << "[REDACTED]"
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", last_authorized_time="
      @last_authorized_time.inspect(io)
      io << ">"
    end
  end

  class DescribeEventBusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name or ARN of the event bus to show details for. If you omit
    # this, the default event bus is displayed.
    member name : ::String, "Name"

    define_shape_methods
  end

  class DescribeEventBusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the event bus. Currently, this is always `default`.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the account permitted to write
    # events to the current account.
    member arn : ::String, "Arn"

    # The policy that enables the external account to send events to your
    # account.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  class DescribeEventSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the partner event source to display the details of.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DescribeEventSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the partner event source.
    member arn : ::String, "Arn"

    # The name of the SaaS partner that created the event source.
    member created_by : ::String, "CreatedBy"

    # The date and time that the event source was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the event source will expire if you do not
    # create a matching event bus.
    member expiration_time : ::Time, "ExpirationTime", converter: AWS::JSON::EpochSecondsConverter

    # The name of the partner event source.
    member name : ::String, "Name"

    # The state of the event source. If it is ACTIVE, you have already
    # created a matching event bus for this event source, and that event bus
    # is active. If it is PENDING, either you haven't yet created a matching
    # event bus, or that event bus is deactivated. If it is DELETED, you
    # have created a matching event bus, but the event source has since been
    # deleted.
    member state : (AWS::CloudWatchEvents::EventSourceState | ::String), "State", converter: AWS::CloudWatchEvents::Converters::EventSourceState

    define_shape_methods
  end

  class DescribePartnerEventSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the event source to display.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DescribePartnerEventSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the event source.
    member arn : ::String, "Arn"

    # The name of the event source.
    member name : ::String, "Name"

    define_shape_methods
  end

  class DescribeReplayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the replay to retrieve.
    member replay_name : ::String, "ReplayName", required: true

    define_shape_methods
  end

  class DescribeReplayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the replay.
    member replay_name : ::String, "ReplayName"

    # The ARN of the replay.
    member replay_arn : ::String, "ReplayArn"

    # The description of the replay.
    member description : ::String, "Description"

    # The current state of the replay.
    member state : (AWS::CloudWatchEvents::ReplayState | ::String), "State", converter: AWS::CloudWatchEvents::Converters::ReplayState

    # The reason that the replay is in the current state.
    member state_reason : ::String, "StateReason"

    # The ARN of the archive events were replayed from.
    member event_source_arn : ::String, "EventSourceArn"

    # A `ReplayDestination` object that contains details about the replay.
    member destination : AWS::CloudWatchEvents::ReplayDestination, "Destination"

    # The time stamp of the first event that was last replayed from the
    # archive.
    member event_start_time : ::Time, "EventStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time stamp for the last event that was replayed from the archive.
    member event_end_time : ::Time, "EventEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the event was last replayed.
    member event_last_replayed_time : ::Time, "EventLastReplayedTime", converter: AWS::JSON::EpochSecondsConverter

    # A time stamp for the time that the replay started.
    member replay_start_time : ::Time, "ReplayStartTime", converter: AWS::JSON::EpochSecondsConverter

    # A time stamp for the time that the replay stopped.
    member replay_end_time : ::Time, "ReplayEndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the rule.
    member name : ::String, "Name", required: true

    # The name or ARN of the event bus associated with the rule. If you omit
    # this, the default event bus is used.
    member event_bus_name : ::String, "EventBusName"

    define_shape_methods
  end

  class DescribeRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the rule.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the rule.
    member arn : ::String, "Arn"

    # The event pattern. For more information, see [Events and Event
    # Patterns](https://docs.aws.amazon.com/eventbridge/latest/userguide/eventbridge-and-event-patterns.html)
    # in the *Amazon EventBridge User Guide*.
    member event_pattern : ::String, "EventPattern"

    # The scheduling expression. For example, "cron(0 20 * * ? *)", "rate(5
    # minutes)".
    member schedule_expression : ::String, "ScheduleExpression"

    # Specifies whether the rule is enabled or disabled.
    member state : (AWS::CloudWatchEvents::RuleState | ::String), "State", converter: AWS::CloudWatchEvents::Converters::RuleState

    # The description of the rule.
    member description : ::String, "Description"

    # The Amazon Resource Name (ARN) of the IAM role associated with the
    # rule.
    member role_arn : ::String, "RoleArn"

    # If this is a managed rule, created by an Amazon Web Services service
    # on your behalf, this field displays the principal name of the Amazon
    # Web Services service that created the rule.
    member managed_by : ::String, "ManagedBy"

    # The name of the event bus associated with the rule.
    member event_bus_name : ::String, "EventBusName"

    # The account ID of the user that created the rule. If you use `PutRule`
    # to put a rule on an event bus in another account, the other account is
    # the owner of the rule, and the rule ARN includes the account ID for
    # that account. However, the value for `CreatedBy` is the account ID as
    # the account that created the rule in the other account.
    member created_by : ::String, "CreatedBy"

    define_shape_methods
  end

  class DisableRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the rule.
    member name : ::String, "Name", required: true

    # The name or ARN of the event bus associated with the rule. If you omit
    # this, the default event bus is used.
    member event_bus_name : ::String, "EventBusName"

    define_shape_methods
  end

  # The custom parameters to be used when the target is an Amazon ECS task.
  class EcsParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the task definition to use if the event target is an Amazon
    # ECS task.
    member task_definition_arn : ::String, "TaskDefinitionArn", required: true

    # The number of tasks to create based on `TaskDefinition`. The default
    # is 1.
    member task_count : ::Int32, "TaskCount"

    # Specifies the launch type on which your task is running. The launch
    # type that you specify here must match one of the launch type
    # (compatibilities) of the target task. The `FARGATE` value is supported
    # only in the Regions where Fargate witt Amazon ECS is supported. For
    # more information, see [Fargate on Amazon
    # ECS](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/AWS-Fargate.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member launch_type : (AWS::CloudWatchEvents::LaunchType | ::String), "LaunchType", converter: AWS::CloudWatchEvents::Converters::LaunchType

    # Use this structure if the Amazon ECS task uses the `awsvpc` network
    # mode. This structure specifies the VPC subnets and security groups
    # associated with the task, and whether a public IP address is to be
    # used. This structure is required if `LaunchType` is `FARGATE` because
    # the `awsvpc` mode is required for Fargate tasks.
    #
    # If you specify `NetworkConfiguration` when the target ECS task does
    # not use the `awsvpc` network mode, the task fails.
    member network_configuration : AWS::CloudWatchEvents::NetworkConfiguration, "NetworkConfiguration"

    # Specifies the platform version for the task. Specify only the numeric
    # portion of the platform version, such as `1.1.0`.
    #
    # This structure is used only if `LaunchType` is `FARGATE`. For more
    # information about valid platform versions, see [Fargate Platform
    # Versions](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/platform_versions.html)
    # in the *Amazon Elastic Container Service Developer Guide*.
    member platform_version : ::String, "PlatformVersion"

    # Specifies an ECS task group for the task. The maximum length is 255
    # characters.
    member group : ::String, "Group"

    # The capacity provider strategy to use for the task.
    #
    # If a `capacityProviderStrategy` is specified, the `launchType`
    # parameter must be omitted. If no `capacityProviderStrategy` or
    # launchType is specified, the `defaultCapacityProviderStrategy` for the
    # cluster is used.
    member capacity_provider_strategy : ::Array(AWS::CloudWatchEvents::CapacityProviderStrategyItem), "CapacityProviderStrategy"

    # Specifies whether to enable Amazon ECS managed tags for the task. For
    # more information, see [Tagging Your Amazon ECS
    # Resources](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-using-tags.html)
    # in the Amazon Elastic Container Service Developer Guide.
    member enable_ecs_managed_tags : ::Bool, "EnableECSManagedTags", default: false

    # Whether or not to enable the execute command functionality for the
    # containers in this task. If true, this enables execute command
    # functionality on all containers in the task.
    member enable_execute_command : ::Bool, "EnableExecuteCommand", default: false

    # An array of placement constraint objects to use for the task. You can
    # specify up to 10 constraints per task (including constraints in the
    # task definition and those specified at runtime).
    member placement_constraints : ::Array(AWS::CloudWatchEvents::PlacementConstraint), "PlacementConstraints"

    # The placement strategy objects to use for the task. You can specify a
    # maximum of five strategy rules per task.
    member placement_strategy : ::Array(AWS::CloudWatchEvents::PlacementStrategy), "PlacementStrategy"

    # Specifies whether to propagate the tags from the task definition to
    # the task. If no value is specified, the tags are not propagated. Tags
    # can only be propagated to the task during task creation. To add tags
    # to a task after task creation, use the TagResource API action.
    member propagate_tags : (AWS::CloudWatchEvents::PropagateTags | ::String), "PropagateTags", converter: AWS::CloudWatchEvents::Converters::PropagateTags

    # The reference ID to use for the task.
    member reference_id : ::String, "ReferenceId"

    # The metadata that you apply to the task to help you categorize and
    # organize them. Each tag consists of a key and an optional value, both
    # of which you define. To learn more, see
    # [RunTask](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_RunTask.html#ECS-RunTask-request-tags)
    # in the Amazon ECS API Reference.
    member tags : ::Array(AWS::CloudWatchEvents::Tag), "Tags"

    define_shape_methods
  end

  class EnableRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the rule.
    member name : ::String, "Name", required: true

    # The name or ARN of the event bus associated with the rule. If you omit
    # this, the default event bus is used.
    member event_bus_name : ::String, "EventBusName"

    define_shape_methods
  end

  # An event bus receives events from a source and routes them to rules
  # associated with that event bus. Your account's default event bus
  # receives events from Amazon Web Services services. A custom event bus
  # can receive events from your custom applications and services. A partner
  # event bus receives events from an event source created by an SaaS
  # partner. These events come from the partners services or applications.
  class EventBus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the event bus.
    member name : ::String, "Name"

    # The ARN of the event bus.
    member arn : ::String, "Arn"

    # The permissions policy of the event bus, describing which other Amazon
    # Web Services accounts can write events to this event bus.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  # A partner event source is created by an SaaS partner. If a customer
  # creates a partner event bus that matches this event source, that Amazon
  # Web Services account can receive events from the partner's applications
  # or services.
  class EventSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the event source.
    member arn : ::String, "Arn"

    # The name of the partner that created the event source.
    member created_by : ::String, "CreatedBy"

    # The date and time the event source was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the event source will expire, if the Amazon Web
    # Services account doesn't create a matching event bus for it.
    member expiration_time : ::Time, "ExpirationTime", converter: AWS::JSON::EpochSecondsConverter

    # The name of the event source.
    member name : ::String, "Name"

    # The state of the event source. If it is ACTIVE, you have already
    # created a matching event bus for this event source, and that event bus
    # is active. If it is PENDING, either you haven't yet created a matching
    # event bus, or that event bus is deactivated. If it is DELETED, you
    # have created a matching event bus, but the event source has since been
    # deleted.
    member state : (AWS::CloudWatchEvents::EventSourceState | ::String), "State", converter: AWS::CloudWatchEvents::Converters::EventSourceState

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchEvents::EventSourceState, EventSourceState,
    {Pending, "PENDING", ""},
    {Active, "ACTIVE", ""},
    {Deleted, "DELETED", ""},
  )

  # These are custom parameter to be used when the target is an API Gateway
  # REST APIs or EventBridge ApiDestinations. In the latter case, these are
  # merged with any InvocationParameters specified on the Connection, with
  # any values from the Connection taking precedence.
  class HttpParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The path parameter values to be used to populate API Gateway REST API
    # or EventBridge ApiDestination path wildcards ("*").
    member path_parameter_values : ::Array(::String), "PathParameterValues"

    # The headers that need to be sent as part of request invoking the API
    # Gateway REST API or EventBridge ApiDestination.
    member header_parameters : ::Hash(::String, ::String), "HeaderParameters"

    # The query string keys/values that need to be sent as part of request
    # invoking the API Gateway REST API or EventBridge ApiDestination.
    member query_string_parameters : ::Hash(::String, ::String), "QueryStringParameters"

    define_shape_methods
  end

  struct IllegalStatusExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An error occurred because a replay can be canceled only when the state
  # is Running or Starting.
  class IllegalStatusException < ServiceError
    json_error IllegalStatusExceptionPayload, message: message, message_key: "message"
  end

  # Contains the parameters needed for you to provide custom input to a
  # target based on one or more pieces of data extracted from the event.
  class InputTransformer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Input template where you specify placeholders that will be filled with
    # the values of the keys from `InputPathsMap` to customize the data sent
    # to the target. Enclose each `InputPathsMaps` value in brackets: The
    # InputTemplate must be valid JSON.
    #
    # If `InputTemplate` is a JSON object (surrounded by curly braces), the
    # following restrictions apply:
    #
    # - The placeholder cannot be used as an object key.
    #
    # The following example shows the syntax for using `InputPathsMap` and
    # `InputTemplate`.
    #
    # `"InputTransformer":`
    #
    # `{`
    #
    # `"InputPathsMap": {"instance": "$.detail.instance","status":
    # "$.detail.status"},`
    #
    # `"InputTemplate": " is in state "`
    #
    # `}`
    #
    # To have the `InputTemplate` include quote marks within a JSON string,
    # escape each quote marks with a slash, as in the following example:
    #
    # `"InputTransformer":`
    #
    # `{`
    #
    # `"InputPathsMap": {"instance": "$.detail.instance","status":
    # "$.detail.status"},`
    #
    # `"InputTemplate": " is in state \"\""`
    #
    # `}`
    #
    # The `InputTemplate` can also be valid JSON with varibles in quotes or
    # out, as in the following example:
    #
    # `"InputTransformer":`
    #
    # `{`
    #
    # `"InputPathsMap": {"instance": "$.detail.instance","status":
    # "$.detail.status"},`
    #
    # `"InputTemplate": '{"myInstance": ,"myStatus": " is in state \"\""}'`
    #
    # `}`
    member input_template : ::String, "InputTemplate", required: true

    # Map of JSON paths to be extracted from the event. You can then insert
    # these in the template in `InputTemplate` to produce the output you
    # want to be sent to the target.
    #
    # `InputPathsMap` is an array key-value pairs, where each value is a
    # valid JSON path. You can have as many as 100 key-value pairs. You must
    # use JSON dot notation, not bracket notation.
    #
    # The keys cannot start with "Amazon Web Services."
    member input_paths_map : ::Hash(::String, ::String), "InputPathsMap"

    define_shape_methods
  end

  struct InternalExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception occurs due to unexpected causes.
  class InternalException < ServiceError
    json_error InternalExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidEventPatternExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The event pattern is not valid.
  class InvalidEventPatternException < ServiceError
    json_error InvalidEventPatternExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified state is not a valid state for an event source.
  class InvalidStateException < ServiceError
    json_error InvalidStateExceptionPayload, message: message, message_key: "message"
  end

  # This object enables you to specify a JSON path to extract from the event
  # and use as the partition key for the Amazon Kinesis data stream, so that
  # you can control the shard to which the event goes. If you do not include
  # this parameter, the default is to use the `eventId` as the partition
  # key.
  class KinesisParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The JSON path to be extracted from the event and used as the partition
    # key. For more information, see [Amazon Kinesis Streams Key
    # Concepts](https://docs.aws.amazon.com/streams/latest/dev/key-concepts.html#partition-key)
    # in the *Amazon Kinesis Streams Developer Guide*.
    member partition_key_path : ::String, "PartitionKeyPath", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchEvents::LaunchType, LaunchType,
    {Ec2, "EC2", ""},
    {Fargate, "FARGATE", ""},
    {External, "EXTERNAL", ""},
  )

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed because it attempted to create resource beyond the
  # allowed service quota.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class ListApiDestinationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A name prefix to filter results returned. Only API destinations with a
    # name that starts with the prefix are returned.
    member name_prefix : ::String, "NamePrefix"

    # The ARN of the connection specified for the API destination.
    member connection_arn : ::String, "ConnectionArn"

    # The token returned by a previous call to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken"

    # The maximum number of API destinations to include in the response.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListApiDestinationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `ApiDestination` objects that include information about an
    # API destination.
    member api_destinations : ::Array(AWS::CloudWatchEvents::ApiDestination), "ApiDestinations"

    # A token you can use in a subsequent request to retrieve the next set
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListArchivesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A name prefix to filter the archives returned. Only archives with name
    # that match the prefix are returned.
    member name_prefix : ::String, "NamePrefix"

    # The ARN of the event source associated with the archive.
    member event_source_arn : ::String, "EventSourceArn"

    # The state of the archive.
    member state : (AWS::CloudWatchEvents::ArchiveState | ::String), "State", converter: AWS::CloudWatchEvents::Converters::ArchiveState

    # The token returned by a previous call to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListArchivesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `Archive` objects that include details about an archive.
    member archives : ::Array(AWS::CloudWatchEvents::Archive), "Archives"

    # The token returned by a previous call to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListConnectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A name prefix to filter results returned. Only connections with a name
    # that starts with the prefix are returned.
    member name_prefix : ::String, "NamePrefix"

    # The state of the connection.
    member connection_state : (AWS::CloudWatchEvents::ConnectionState | ::String), "ConnectionState", converter: AWS::CloudWatchEvents::Converters::ConnectionState

    # The token returned by a previous call to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken"

    # The maximum number of connections to return.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListConnectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of connections objects that include details about the
    # connections.
    member connections : ::Array(AWS::CloudWatchEvents::Connection), "Connections"

    # A token you can use in a subsequent request to retrieve the next set
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListEventBusesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifying this limits the results to only those event buses with
    # names that start with the specified prefix.
    member name_prefix : ::String, "NamePrefix"

    # The token returned by a previous call to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken"

    # Specifying this limits the number of results returned by this
    # operation. The operation also returns a NextToken which you can use in
    # a subsequent operation to retrieve the next set of results.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListEventBusesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This list of event buses.
    member event_buses : ::Array(AWS::CloudWatchEvents::EventBus), "EventBuses"

    # A token you can use in a subsequent operation to retrieve the next set
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListEventSourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifying this limits the results to only those partner event sources
    # with names that start with the specified prefix.
    member name_prefix : ::String, "NamePrefix"

    # The token returned by a previous call to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken"

    # Specifying this limits the number of results returned by this
    # operation. The operation also returns a NextToken which you can use in
    # a subsequent operation to retrieve the next set of results.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListEventSourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of event sources.
    member event_sources : ::Array(AWS::CloudWatchEvents::EventSource), "EventSources"

    # A token you can use in a subsequent operation to retrieve the next set
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPartnerEventSourceAccountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the partner event source to display account information
    # about.
    member event_source_name : ::String, "EventSourceName", required: true

    # The token returned by a previous call to this operation. Specifying
    # this retrieves the next set of results.
    member next_token : ::String, "NextToken"

    # Specifying this limits the number of results returned by this
    # operation. The operation also returns a NextToken which you can use in
    # a subsequent operation to retrieve the next set of results.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListPartnerEventSourceAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of partner event sources returned by the operation.
    member partner_event_source_accounts : ::Array(AWS::CloudWatchEvents::PartnerEventSourceAccount), "PartnerEventSourceAccounts"

    # A token you can use in a subsequent operation to retrieve the next set
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPartnerEventSourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # If you specify this, the results are limited to only those partner
    # event sources that start with the string you specify.
    member name_prefix : ::String, "NamePrefix", required: true

    # The token returned by a previous call to this operation. Specifying
    # this retrieves the next set of results.
    member next_token : ::String, "NextToken"

    # pecifying this limits the number of results returned by this
    # operation. The operation also returns a NextToken which you can use in
    # a subsequent operation to retrieve the next set of results.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListPartnerEventSourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of partner event sources returned by the operation.
    member partner_event_sources : ::Array(AWS::CloudWatchEvents::PartnerEventSource), "PartnerEventSources"

    # A token you can use in a subsequent operation to retrieve the next set
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListReplaysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A name prefix to filter the replays returned. Only replays with name
    # that match the prefix are returned.
    member name_prefix : ::String, "NamePrefix"

    # The state of the replay.
    member state : (AWS::CloudWatchEvents::ReplayState | ::String), "State", converter: AWS::CloudWatchEvents::Converters::ReplayState

    # The ARN of the archive from which the events are replayed.
    member event_source_arn : ::String, "EventSourceArn"

    # The token returned by a previous call to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken"

    # The maximum number of replays to retrieve.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListReplaysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `Replay` objects that contain information about the
    # replay.
    member replays : ::Array(AWS::CloudWatchEvents::Replay), "Replays"

    # The token returned by a previous call to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRuleNamesByTargetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the target resource.
    member target_arn : ::String, "TargetArn", required: true

    # The name or ARN of the event bus to list rules for. If you omit this,
    # the default event bus is used.
    member event_bus_name : ::String, "EventBusName"

    # The token returned by a previous call to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListRuleNamesByTargetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of the rules that can invoke the given target.
    member rule_names : ::Array(::String), "RuleNames"

    # Indicates whether there are additional results to retrieve. If there
    # are no more results, the value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The prefix matching the rule name.
    member name_prefix : ::String, "NamePrefix"

    # The name or ARN of the event bus to list the rules for. If you omit
    # this, the default event bus is used.
    member event_bus_name : ::String, "EventBusName"

    # The token returned by a previous call to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The rules that match the specified criteria.
    member rules : ::Array(AWS::CloudWatchEvents::Rule), "Rules"

    # Indicates whether there are additional results to retrieve. If there
    # are no more results, the value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the EventBridge resource for which you want to view tags.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tag keys and values associated with the resource you
    # specified
    member tags : ::Array(AWS::CloudWatchEvents::Tag), "Tags"

    define_shape_methods
  end

  class ListTargetsByRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the rule.
    member rule : ::String, "Rule", required: true

    # The name or ARN of the event bus associated with the rule. If you omit
    # this, the default event bus is used.
    member event_bus_name : ::String, "EventBusName"

    # The token returned by a previous call to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class ListTargetsByRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The targets assigned to the rule.
    member targets : ::Array(AWS::CloudWatchEvents::Target), "Targets"

    # Indicates whether there are additional results to retrieve. If there
    # are no more results, the value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct ManagedRuleExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This rule was created by an Amazon Web Services service on behalf of
  # your account. It is managed by that service. If you see this error in
  # response to `DeleteRule` or `RemoveTargets`, you can use the `Force`
  # parameter in those calls to delete the rule or remove targets from the
  # rule. You cannot modify these managed rules by using `DisableRule`,
  # `EnableRule`, `PutTargets`, `PutRule`, `TagResource`, or
  # `UntagResource`.
  class ManagedRuleException < ServiceError
    json_error ManagedRuleExceptionPayload, message: message, message_key: "message"
  end

  # This structure specifies the network configuration for an ECS task.
  class NetworkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Use this structure to specify the VPC subnets and security groups for
    # the task, and whether a public IP address is to be used. This
    # structure is relevant only for ECS tasks that use the `awsvpc` network
    # mode.
    member awsvpc_configuration : AWS::CloudWatchEvents::AwsVpcConfiguration, "awsvpcConfiguration"

    define_shape_methods
  end

  struct OperationDisabledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The operation you are attempting is not available in this region.
  class OperationDisabledException < ServiceError
    json_error OperationDisabledExceptionPayload, message: message, message_key: "message"
  end

  # A partner event source is created by an SaaS partner. If a customer
  # creates a partner event bus that matches this event source, that Amazon
  # Web Services account can receive events from the partner's applications
  # or services.
  class PartnerEventSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the partner event source.
    member arn : ::String, "Arn"

    # The name of the partner event source.
    member name : ::String, "Name"

    define_shape_methods
  end

  # The Amazon Web Services account that a partner event source has been
  # offered to.
  class PartnerEventSourceAccount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that the partner event source was
    # offered to.
    member account : ::String, "Account"

    # The date and time the event source was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the event source will expire, if the Amazon Web
    # Services account doesn't create a matching event bus for it.
    member expiration_time : ::Time, "ExpirationTime", converter: AWS::JSON::EpochSecondsConverter

    # The state of the event source. If it is ACTIVE, you have already
    # created a matching event bus for this event source, and that event bus
    # is active. If it is PENDING, either you haven't yet created a matching
    # event bus, or that event bus is deactivated. If it is DELETED, you
    # have created a matching event bus, but the event source has since been
    # deleted.
    member state : (AWS::CloudWatchEvents::EventSourceState | ::String), "State", converter: AWS::CloudWatchEvents::Converters::EventSourceState

    define_shape_methods
  end

  # An object representing a constraint on task placement. To learn more,
  # see [Task Placement
  # Constraints](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-placement-constraints.html)
  # in the Amazon Elastic Container Service Developer Guide.
  class PlacementConstraint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of constraint. Use distinctInstance to ensure that each task
    # in a particular group is running on a different container instance.
    # Use memberOf to restrict the selection to a group of valid candidates.
    member type_ : (AWS::CloudWatchEvents::PlacementConstraintType | ::String), "type", converter: AWS::CloudWatchEvents::Converters::PlacementConstraintType

    # A cluster query language expression to apply to the constraint. You
    # cannot specify an expression if the constraint type is
    # `distinctInstance`. To learn more, see [Cluster Query
    # Language](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/cluster-query-language.html)
    # in the Amazon Elastic Container Service Developer Guide.
    member expression : ::String, "expression"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchEvents::PlacementConstraintType, PlacementConstraintType,
    {DistinctInstance, "distinctInstance", ""},
    {MemberOf, "memberOf", ""},
  )

  # The task placement strategy for a task or service. To learn more, see
  # [Task Placement
  # Strategies](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-placement-strategies.html)
  # in the Amazon Elastic Container Service Service Developer Guide.
  class PlacementStrategy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of placement strategy. The random placement strategy randomly
    # places tasks on available candidates. The spread placement strategy
    # spreads placement across available candidates evenly based on the
    # field parameter. The binpack strategy places tasks on available
    # candidates that have the least available amount of the resource that
    # is specified with the field parameter. For example, if you binpack on
    # memory, a task is placed on the instance with the least amount of
    # remaining memory (but still enough to run the task).
    member type_ : (AWS::CloudWatchEvents::PlacementStrategyType | ::String), "type", converter: AWS::CloudWatchEvents::Converters::PlacementStrategyType

    # The field to apply the placement strategy against. For the spread
    # placement strategy, valid values are instanceId (or host, which has
    # the same effect), or any platform or custom attribute that is applied
    # to a container instance, such as attribute:ecs.availability-zone. For
    # the binpack placement strategy, valid values are cpu and memory. For
    # the random placement strategy, this field is not used.
    member field : ::String, "field"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchEvents::PlacementStrategyType, PlacementStrategyType,
    {Random, "random", ""},
    {Spread, "spread", ""},
    {Binpack, "binpack", ""},
  )

  struct PolicyLengthExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The event bus policy is too long. For more information, see the limits.
  class PolicyLengthExceededException < ServiceError
    json_error PolicyLengthExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchEvents::PropagateTags, PropagateTags,
    {TaskDefinition, "TASK_DEFINITION", ""},
  )

  class PutEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The entry that defines an event in your system. You can specify
    # several parameters for the entry such as the source and type of the
    # event, resources associated with the event, and so on.
    member entries : ::Array(AWS::CloudWatchEvents::PutEventsRequestEntry), "Entries", required: true

    define_shape_methods
  end

  # Represents an event to be submitted.
  class PutEventsRequestEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time stamp of the event, per
    # [RFC3339](https://www.rfc-editor.org/rfc/rfc3339.txt). If no time
    # stamp is provided, the time stamp of the
    # [PutEvents](https://docs.aws.amazon.com/eventbridge/latest/APIReference/API_PutEvents.html)
    # call is used.
    member time : ::Time, "Time", converter: AWS::JSON::EpochSecondsConverter

    # The source of the event.
    member source : ::String, "Source"

    # Amazon Web Services resources, identified by Amazon Resource Name
    # (ARN), which the event primarily concerns. Any number, including zero,
    # may be present.
    member resources : ::Array(::String), "Resources"

    # Free-form string used to decide what fields to expect in the event
    # detail.
    member detail_type : ::String, "DetailType"

    # A valid JSON string. There is no other schema imposed. The JSON string
    # may contain fields and nested subobjects.
    member detail : ::String, "Detail"

    # The name or ARN of the event bus to receive the event. Only the rules
    # that are associated with this event bus are used to match the event.
    # If you omit this, the default event bus is used.
    member event_bus_name : ::String, "EventBusName"

    # An X-Ray trade header, which is an http header (X-Amzn-Trace-Id) that
    # contains the trace-id associated with the event.
    #
    # To learn more about X-Ray trace headers, see [Tracing
    # header](https://docs.aws.amazon.com/xray/latest/devguide/xray-concepts.html#xray-concepts-tracingheader)
    # in the X-Ray Developer Guide.
    member trace_header : ::String, "TraceHeader"

    define_shape_methods
  end

  class PutEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of failed entries.
    member failed_entry_count : ::Int32, "FailedEntryCount", default: 0

    # The successfully and unsuccessfully ingested events results. If the
    # ingestion was successful, the entry has the event ID in it. Otherwise,
    # you can use the error code and error message to identify the problem
    # with the entry.
    member entries : ::Array(AWS::CloudWatchEvents::PutEventsResultEntry), "Entries"

    define_shape_methods
  end

  # Represents an event that failed to be submitted.
  class PutEventsResultEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the event.
    member event_id : ::String, "EventId"

    # The error code that indicates why the event submission failed.
    member error_code : ::String, "ErrorCode"

    # The error message that explains why the event submission failed.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  class PutPartnerEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of events to write to the event bus.
    member entries : ::Array(AWS::CloudWatchEvents::PutPartnerEventsRequestEntry), "Entries", required: true

    define_shape_methods
  end

  # The details about an event generated by an SaaS partner.
  class PutPartnerEventsRequestEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time of the event.
    member time : ::Time, "Time", converter: AWS::JSON::EpochSecondsConverter

    # The event source that is generating the entry.
    member source : ::String, "Source"

    # Amazon Web Services resources, identified by Amazon Resource Name
    # (ARN), which the event primarily concerns. Any number, including zero,
    # may be present.
    member resources : ::Array(::String), "Resources"

    # A free-form string used to decide what fields to expect in the event
    # detail.
    member detail_type : ::String, "DetailType"

    # A valid JSON string. There is no other schema imposed. The JSON string
    # may contain fields and nested subobjects.
    member detail : ::String, "Detail"

    define_shape_methods
  end

  class PutPartnerEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of events from this operation that could not be written to
    # the partner event bus.
    member failed_entry_count : ::Int32, "FailedEntryCount", default: 0

    # The list of events from this operation that were successfully written
    # to the partner event bus.
    member entries : ::Array(AWS::CloudWatchEvents::PutPartnerEventsResultEntry), "Entries"

    define_shape_methods
  end

  # Represents an event that a partner tried to generate, but failed.
  class PutPartnerEventsResultEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the event.
    member event_id : ::String, "EventId"

    # The error code that indicates why the event submission failed.
    member error_code : ::String, "ErrorCode"

    # The error message that explains why the event submission failed.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  class PutPermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the event bus associated with the rule. If you omit this,
    # the default event bus is used.
    member event_bus_name : ::String, "EventBusName"

    # The action that you are enabling the other account to perform.
    member action : ::String, "Action"

    # The 12-digit Amazon Web Services account ID that you are permitting to
    # put events to your default event bus. Specify "*" to permit any
    # account to put events to your default event bus.
    #
    # If you specify "*" without specifying `Condition`, avoid creating
    # rules that may match undesirable events. To create more secure rules,
    # make sure that the event pattern for each rule contains an `account`
    # field with a specific account ID from which to receive events. Rules
    # with an account field do not match any events sent from other
    # accounts.
    member principal : ::String, "Principal"

    # An identifier string for the external account that you are granting
    # permissions to. If you later want to revoke the permission for this
    # external account, specify this `StatementId` when you run
    # [RemovePermission](https://docs.aws.amazon.com/eventbridge/latest/APIReference/API_RemovePermission.html).
    member statement_id : ::String, "StatementId"

    # This parameter enables you to limit the permission to accounts that
    # fulfill a certain condition, such as being a member of a certain
    # Amazon Web Services organization. For more information about Amazon
    # Web Services Organizations, see [What Is Amazon Web Services
    # Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_introduction.html)
    # in the *Amazon Web Services Organizations User Guide*.
    #
    # If you specify `Condition` with an Amazon Web Services organization
    # ID, and specify "*" as the value for `Principal`, you grant permission
    # to all the accounts in the named organization.
    #
    # The `Condition` is a JSON string which must contain `Type`, `Key`, and
    # `Value` fields.
    member condition : AWS::CloudWatchEvents::Condition, "Condition"

    # A JSON string that describes the permission policy statement. You can
    # include a `Policy` parameter in the request instead of using the
    # `StatementId`, `Action`, `Principal`, or `Condition` parameters.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  class PutRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the rule that you are creating or updating.
    member name : ::String, "Name", required: true

    # The scheduling expression. For example, "cron(0 20 * * ? *)" or
    # "rate(5 minutes)".
    member schedule_expression : ::String, "ScheduleExpression"

    # The event pattern. For more information, see [Events and Event
    # Patterns](https://docs.aws.amazon.com/eventbridge/latest/userguide/eventbridge-and-event-patterns.html)
    # in the *Amazon EventBridge User Guide*.
    member event_pattern : ::String, "EventPattern"

    # Indicates whether the rule is enabled or disabled.
    member state : (AWS::CloudWatchEvents::RuleState | ::String), "State", converter: AWS::CloudWatchEvents::Converters::RuleState

    # A description of the rule.
    member description : ::String, "Description"

    # The Amazon Resource Name (ARN) of the IAM role associated with the
    # rule.
    #
    # If you're setting an event bus in another account as the target and
    # that account granted permission to your account through an
    # organization instead of directly by the account ID, you must specify a
    # `RoleArn` with proper permissions in the `Target` structure, instead
    # of here in this parameter.
    member role_arn : ::String, "RoleArn"

    # The list of key-value pairs to associate with the rule.
    member tags : ::Array(AWS::CloudWatchEvents::Tag), "Tags"

    # The name or ARN of the event bus to associate with this rule. If you
    # omit this, the default event bus is used.
    member event_bus_name : ::String, "EventBusName"

    define_shape_methods
  end

  class PutRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the rule.
    member rule_arn : ::String, "RuleArn"

    define_shape_methods
  end

  class PutTargetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the rule.
    member rule : ::String, "Rule", required: true

    # The name or ARN of the event bus associated with the rule. If you omit
    # this, the default event bus is used.
    member event_bus_name : ::String, "EventBusName"

    # **Required.**
    # The targets to update or add to the rule.
    member targets : ::Array(AWS::CloudWatchEvents::Target), "Targets", required: true

    define_shape_methods
  end

  class PutTargetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of failed entries.
    member failed_entry_count : ::Int32, "FailedEntryCount", default: 0

    # The failed target entries.
    member failed_entries : ::Array(AWS::CloudWatchEvents::PutTargetsResultEntry), "FailedEntries"

    define_shape_methods
  end

  # Represents a target that failed to be added to a rule.
  class PutTargetsResultEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the target.
    member target_id : ::String, "TargetId"

    # The error code that indicates why the target addition failed. If the
    # value is `ConcurrentModificationException`, too many requests were
    # made at the same time.
    member error_code : ::String, "ErrorCode"

    # The error message that explains why the target addition failed.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # These are custom parameters to be used when the target is a Amazon
  # Redshift cluster to invoke the Amazon Redshift Data API ExecuteStatement
  # based on EventBridge events.
  class RedshiftDataParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the database. Required when authenticating using temporary
    # credentials.
    member database : ::String, "Database", required: true

    # **Required.**
    # The SQL statement text to run.
    member sql : ::String, "Sql", required: true

    # The name or ARN of the secret that enables access to the database.
    # Required when authenticating using Amazon Web Services Secrets
    # Manager.
    member secret_manager_arn : ::String, "SecretManagerArn"

    # The database user name. Required when authenticating using temporary
    # credentials.
    member db_user : ::String, "DbUser"

    # The name of the SQL statement. You can name the SQL statement when you
    # create it to identify the query.
    member statement_name : ::String, "StatementName"

    # Indicates whether to send an event back to EventBridge after the SQL
    # statement runs.
    member with_event : ::Bool, "WithEvent", default: false

    define_shape_methods
  end

  class RemovePermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The statement ID corresponding to the account that is no longer
    # allowed to put events to the default event bus.
    member statement_id : ::String, "StatementId"

    # Specifies whether to remove all permissions.
    member remove_all_permissions : ::Bool, "RemoveAllPermissions"

    # The name of the event bus to revoke permissions for. If you omit this,
    # the default event bus is used.
    member event_bus_name : ::String, "EventBusName"

    define_shape_methods
  end

  class RemoveTargetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the rule.
    member rule : ::String, "Rule", required: true

    # The name or ARN of the event bus associated with the rule. If you omit
    # this, the default event bus is used.
    member event_bus_name : ::String, "EventBusName"

    # **Required.**
    # The IDs of the targets to remove from the rule.
    member ids : ::Array(::String), "Ids", required: true

    # If this is a managed rule, created by an Amazon Web Services service
    # on your behalf, you must specify `Force` as `True` to remove targets.
    # This parameter is ignored for rules that are not managed rules. You
    # can check whether a rule is a managed rule by using `DescribeRule` or
    # `ListRules` and checking the `ManagedBy` field of the response.
    member force : ::Bool, "Force"

    define_shape_methods
  end

  class RemoveTargetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of failed entries.
    member failed_entry_count : ::Int32, "FailedEntryCount", default: 0

    # The failed target entries.
    member failed_entries : ::Array(AWS::CloudWatchEvents::RemoveTargetsResultEntry), "FailedEntries"

    define_shape_methods
  end

  # Represents a target that failed to be removed from a rule.
  class RemoveTargetsResultEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the target.
    member target_id : ::String, "TargetId"

    # The error code that indicates why the target removal failed. If the
    # value is `ConcurrentModificationException`, too many requests were
    # made at the same time.
    member error_code : ::String, "ErrorCode"

    # The error message that explains why the target removal failed.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # A `Replay` object that contains details about a replay.
  class Replay
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the replay.
    member replay_name : ::String, "ReplayName"

    # The ARN of the archive to replay event from.
    member event_source_arn : ::String, "EventSourceArn"

    # The current state of the replay.
    member state : (AWS::CloudWatchEvents::ReplayState | ::String), "State", converter: AWS::CloudWatchEvents::Converters::ReplayState

    # A description of why the replay is in the current state.
    member state_reason : ::String, "StateReason"

    # A time stamp for the time to start replaying events. This is
    # determined by the time in the event as described in
    # [Time](https://docs.aws.amazon.com/eventbridge/latest/APIReference/API_PutEventsRequestEntry.html#eventbridge-Type-PutEventsRequestEntry-Time).
    member event_start_time : ::Time, "EventStartTime", converter: AWS::JSON::EpochSecondsConverter

    # A time stamp for the time to start replaying events. Any event with a
    # creation time prior to the `EventEndTime` specified is replayed.
    member event_end_time : ::Time, "EventEndTime", converter: AWS::JSON::EpochSecondsConverter

    # A time stamp for the time that the last event was replayed.
    member event_last_replayed_time : ::Time, "EventLastReplayedTime", converter: AWS::JSON::EpochSecondsConverter

    # A time stamp for the time that the replay started.
    member replay_start_time : ::Time, "ReplayStartTime", converter: AWS::JSON::EpochSecondsConverter

    # A time stamp for the time that the replay completed.
    member replay_end_time : ::Time, "ReplayEndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A `ReplayDestination` object that contains details about a replay.
  class ReplayDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the event bus to replay event to. You can replay events
    # only to the event bus specified to create the archive.
    member arn : ::String, "Arn", required: true

    # A list of ARNs for rules to replay events to.
    member filter_arns : ::Array(::String), "FilterArns"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchEvents::ReplayState, ReplayState,
    {Starting, "STARTING", ""},
    {Running, "RUNNING", ""},
    {Cancelling, "CANCELLING", ""},
    {Completed, "COMPLETED", ""},
    {Cancelled, "CANCELLED", ""},
    {Failed, "FAILED", ""},
  )

  struct ResourceAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource you are trying to create already exists.
  class ResourceAlreadyExistsException < ServiceError
    json_error ResourceAlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An entity that you specified does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # A `RetryPolicy` object that includes information about the retry policy
  # settings.
  class RetryPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of retry attempts to make before the request fails.
    # Retry attempts continue until either the maximum number of attempts is
    # made or until the duration of the `MaximumEventAgeInSeconds` is met.
    member maximum_retry_attempts : ::Int32, "MaximumRetryAttempts"

    # The maximum amount of time, in seconds, to continue to make retry
    # attempts.
    member maximum_event_age_in_seconds : ::Int32, "MaximumEventAgeInSeconds"

    define_shape_methods
  end

  # Contains information about a rule in Amazon EventBridge.
  class Rule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the rule.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the rule.
    member arn : ::String, "Arn"

    # The event pattern of the rule. For more information, see [Events and
    # Event
    # Patterns](https://docs.aws.amazon.com/eventbridge/latest/userguide/eventbridge-and-event-patterns.html)
    # in the *Amazon EventBridge User Guide*.
    member event_pattern : ::String, "EventPattern"

    # The state of the rule.
    member state : (AWS::CloudWatchEvents::RuleState | ::String), "State", converter: AWS::CloudWatchEvents::Converters::RuleState

    # The description of the rule.
    member description : ::String, "Description"

    # The scheduling expression. For example, "cron(0 20 * * ? *)", "rate(5
    # minutes)". For more information, see [Creating an Amazon EventBridge
    # rule that runs on a
    # schedule](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-create-rule-schedule.html).
    member schedule_expression : ::String, "ScheduleExpression"

    # The Amazon Resource Name (ARN) of the role that is used for target
    # invocation.
    #
    # If you're setting an event bus in another account as the target and
    # that account granted permission to your account through an
    # organization instead of directly by the account ID, you must specify a
    # `RoleArn` with proper permissions in the `Target` structure, instead
    # of here in this parameter.
    member role_arn : ::String, "RoleArn"

    # If the rule was created on behalf of your account by an Amazon Web
    # Services service, this field displays the principal name of the
    # service that created the rule.
    member managed_by : ::String, "ManagedBy"

    # The name or ARN of the event bus associated with the rule. If you omit
    # this, the default event bus is used.
    member event_bus_name : ::String, "EventBusName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudWatchEvents::RuleState, RuleState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # This parameter contains the criteria (either InstanceIds or a tag) used
  # to specify which EC2 instances are to be sent the command.
  class RunCommandParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Currently, we support including only one RunCommandTarget block, which
    # specifies either an array of InstanceIds or a tag.
    member run_command_targets : ::Array(AWS::CloudWatchEvents::RunCommandTarget), "RunCommandTargets", required: true

    define_shape_methods
  end

  # Information about the EC2 instances that are to be sent the command,
  # specified as key-value pairs. Each `RunCommandTarget` block can include
  # only one key, but this key may specify multiple values.
  class RunCommandTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Can be either `tag:` *tag-key* or `InstanceIds`.
    member key : ::String, "Key", required: true

    # **Required.**
    # If `Key` is `tag:` *tag-key*, `Values` is a list of tag values. If
    # `Key` is `InstanceIds`, `Values` is a list of Amazon EC2 instance IDs.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  # Name/Value pair of a parameter to start execution of a SageMaker AI
  # Model Building Pipeline.
  class SageMakerPipelineParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of parameter to start execution of a SageMaker AI Model Building
    # Pipeline.
    member name : ::String, "Name", required: true

    # **Required.**
    # Value of parameter to start execution of a SageMaker AI Model Building
    # Pipeline.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # These are custom parameters to use when the target is a SageMaker AI
  # Model Building Pipeline that starts based on EventBridge events.
  class SageMakerPipelineParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of Parameter names and values for SageMaker AI Model Building
    # Pipeline execution.
    member pipeline_parameter_list : ::Array(AWS::CloudWatchEvents::SageMakerPipelineParameter), "PipelineParameterList"

    define_shape_methods
  end

  # This structure includes the custom parameter to be used when the target
  # is an SQS FIFO queue.
  class SqsParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The FIFO message group ID to use as the target.
    member message_group_id : ::String, "MessageGroupId"

    define_shape_methods
  end

  class StartReplayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the replay to start.
    member replay_name : ::String, "ReplayName", required: true

    # A description for the replay to start.
    member description : ::String, "Description"

    # **Required.**
    # The ARN of the archive to replay events from.
    member event_source_arn : ::String, "EventSourceArn", required: true

    # **Required.**
    # A time stamp for the time to start replaying events. Only events that
    # occurred between the `EventStartTime` and `EventEndTime` are replayed.
    member event_start_time : ::Time, "EventStartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # A time stamp for the time to stop replaying events. Only events that
    # occurred between the `EventStartTime` and `EventEndTime` are replayed.
    member event_end_time : ::Time, "EventEndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # A `ReplayDestination` object that includes details about the
    # destination for the replay.
    member destination : AWS::CloudWatchEvents::ReplayDestination, "Destination", required: true

    define_shape_methods
  end

  class StartReplayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the replay.
    member replay_arn : ::String, "ReplayArn"

    # The state of the replay.
    member state : (AWS::CloudWatchEvents::ReplayState | ::String), "State", converter: AWS::CloudWatchEvents::Converters::ReplayState

    # The reason that the replay is in the state.
    member state_reason : ::String, "StateReason"

    # The time at which the replay started.
    member replay_start_time : ::Time, "ReplayStartTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A key-value pair associated with an Amazon Web Services resource. In
  # EventBridge, rules and event buses support tagging.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A string you can use to assign a value. The combination of tag keys
    # and values can help you organize and categorize your resources.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value for the specified tag key.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the EventBridge resource that you're adding tags to.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The list of key-value pairs to associate with the resource.
    member tags : ::Array(AWS::CloudWatchEvents::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Targets are the resources to be invoked when a rule is triggered. For a
  # complete list of services and resources that can be set as a target, see
  # [PutTargets](https://docs.aws.amazon.com/eventbridge/latest/APIReference/API_PutTargets.html).
  #
  # If you are setting the event bus of another account as the target, and
  # that account granted permission to your account through an organization
  # instead of directly by the account ID, then you must specify a `RoleArn`
  # with proper permissions in the `Target` structure. For more information,
  # see [Sending and Receiving Events Between Amazon Web Services
  # Accounts](https://docs.aws.amazon.com/eventbridge/latest/userguide/eventbridge-cross-account-event-delivery.html)
  # in the *Amazon EventBridge User Guide*.
  class Target
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the target. We recommend using a memorable and unique
    # string.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the target.
    member arn : ::String, "Arn", required: true

    # The Amazon Resource Name (ARN) of the IAM role to be used for this
    # target when the rule is triggered. If one rule triggers multiple
    # targets, you can use a different IAM role for each target.
    member role_arn : ::String, "RoleArn"

    # Valid JSON text passed to the target. In this case, nothing from the
    # event itself is passed to the target. For more information, see [The
    # JavaScript Object Notation (JSON) Data Interchange
    # Format](http://www.rfc-editor.org/rfc/rfc7159.txt).
    member input : ::String, "Input"

    # The value of the JSONPath that is used for extracting part of the
    # matched event when passing it to the target. You must use JSON dot
    # notation, not bracket notation. For more information about JSON paths,
    # see [JSONPath](http://goessner.net/articles/JsonPath/).
    member input_path : ::String, "InputPath"

    # Settings to enable you to provide custom input to a target based on
    # certain event data. You can extract one or more key-value pairs from
    # the event and then use that data to send customized input to the
    # target.
    member input_transformer : AWS::CloudWatchEvents::InputTransformer, "InputTransformer"

    # The custom parameter you can use to control the shard assignment, when
    # the target is a Kinesis data stream. If you do not include this
    # parameter, the default is to use the `eventId` as the partition key.
    member kinesis_parameters : AWS::CloudWatchEvents::KinesisParameters, "KinesisParameters"

    # Parameters used when you are using the rule to invoke Amazon EC2 Run
    # Command.
    member run_command_parameters : AWS::CloudWatchEvents::RunCommandParameters, "RunCommandParameters"

    # Contains the Amazon ECS task definition and task count to be used, if
    # the event target is an Amazon ECS task. For more information about
    # Amazon ECS tasks, see [Task
    # Definitions](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task_defintions.html)
    # in the *Amazon EC2 Container Service Developer Guide*.
    member ecs_parameters : AWS::CloudWatchEvents::EcsParameters, "EcsParameters"

    # If the event target is an Batch job, this contains the job definition,
    # job name, and other parameters. For more information, see
    # [Jobs](https://docs.aws.amazon.com/batch/latest/userguide/jobs.html)
    # in the *Batch User Guide*.
    member batch_parameters : AWS::CloudWatchEvents::BatchParameters, "BatchParameters"

    # Contains the message group ID to use when the target is a FIFO queue.
    #
    # If you specify an SQS FIFO queue as a target, the queue must have
    # content-based deduplication enabled.
    member sqs_parameters : AWS::CloudWatchEvents::SqsParameters, "SqsParameters"

    # Contains the HTTP parameters to use when the target is a API Gateway
    # REST endpoint or EventBridge ApiDestination.
    #
    # If you specify an API Gateway REST API or EventBridge ApiDestination
    # as a target, you can use this parameter to specify headers, path
    # parameters, and query string keys/values as part of your target
    # invoking request. If you're using ApiDestinations, the corresponding
    # Connection can also have these values configured. In case of any
    # conflicting keys, values from the Connection take precedence.
    member http_parameters : AWS::CloudWatchEvents::HttpParameters, "HttpParameters"

    # Contains the Amazon Redshift Data API parameters to use when the
    # target is a Amazon Redshift cluster.
    #
    # If you specify a Amazon Redshift Cluster as a Target, you can use this
    # to specify parameters to invoke the Amazon Redshift Data API
    # ExecuteStatement based on EventBridge events.
    member redshift_data_parameters : AWS::CloudWatchEvents::RedshiftDataParameters, "RedshiftDataParameters"

    # Contains the SageMaker AI Model Building Pipeline parameters to start
    # execution of a SageMaker AI Model Building Pipeline.
    #
    # If you specify a SageMaker AI Model Building Pipeline as a target, you
    # can use this to specify parameters to start a pipeline execution based
    # on EventBridge events.
    member sage_maker_pipeline_parameters : AWS::CloudWatchEvents::SageMakerPipelineParameters, "SageMakerPipelineParameters"

    # The `DeadLetterConfig` that defines the target queue to send
    # dead-letter queue events to.
    member dead_letter_config : AWS::CloudWatchEvents::DeadLetterConfig, "DeadLetterConfig"

    # The `RetryPolicy` object that contains the retry policy configuration
    # to use for the dead-letter queue.
    member retry_policy : AWS::CloudWatchEvents::RetryPolicy, "RetryPolicy"

    define_shape_methods
  end

  class TestEventPatternRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The event pattern. For more information, see [Events and Event
    # Patterns](https://docs.aws.amazon.com/eventbridge/latest/userguide/eventbridge-and-event-patterns.html)
    # in the *Amazon EventBridge User Guide*.
    member event_pattern : ::String, "EventPattern", required: true

    # **Required.**
    # The event, in JSON format, to test against the event pattern. The JSON
    # must follow the format specified in [Amazon Web Services
    # Events](https://docs.aws.amazon.com/eventbridge/latest/userguide/aws-events.html),
    # and the following fields are mandatory:
    #
    # - `id`
    # - `account`
    # - `source`
    # - `time`
    # - `region`
    # - `resources`
    # - `detail-type`
    member event : ::String, "Event", required: true

    define_shape_methods
  end

  class TestEventPatternResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether the event matches the event pattern.
    member result : ::Bool, "Result", default: false

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the EventBridge resource from which you are removing tags.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The list of tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateApiDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the API destination to update.
    member name : ::String, "Name", required: true

    # The name of the API destination to update.
    member description : ::String, "Description"

    # The ARN of the connection to use for the API destination.
    member connection_arn : ::String, "ConnectionArn"

    # The URL to the endpoint to use for the API destination.
    member invocation_endpoint : ::String, "InvocationEndpoint"

    # The method to use for the API destination.
    member http_method : (AWS::CloudWatchEvents::ApiDestinationHttpMethod | ::String), "HttpMethod", converter: AWS::CloudWatchEvents::Converters::ApiDestinationHttpMethod

    # The maximum number of invocations per second to send to the API
    # destination.
    member invocation_rate_limit_per_second : ::Int32, "InvocationRateLimitPerSecond"

    define_shape_methods
  end

  class UpdateApiDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the API destination that was updated.
    member api_destination_arn : ::String, "ApiDestinationArn"

    # The state of the API destination that was updated.
    member api_destination_state : (AWS::CloudWatchEvents::ApiDestinationState | ::String), "ApiDestinationState", converter: AWS::CloudWatchEvents::Converters::ApiDestinationState

    # A time stamp for the time that the API destination was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # A time stamp for the time that the API destination was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UpdateArchiveRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the archive to update.
    member archive_name : ::String, "ArchiveName", required: true

    # The description for the archive.
    member description : ::String, "Description"

    # The event pattern to use to filter events sent to the archive.
    member event_pattern : ::String, "EventPattern"

    # The number of days to retain events in the archive.
    member retention_days : ::Int32, "RetentionDays"

    define_shape_methods
  end

  class UpdateArchiveResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the archive.
    member archive_arn : ::String, "ArchiveArn"

    # The state of the archive.
    member state : (AWS::CloudWatchEvents::ArchiveState | ::String), "State", converter: AWS::CloudWatchEvents::Converters::ArchiveState

    # The reason that the archive is in the current state.
    member state_reason : ::String, "StateReason"

    # The time at which the archive was updated.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains the API key authorization parameters to use to update the
  # connection.
  class UpdateConnectionApiKeyAuthRequestParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the API key to use for authorization.
    member api_key_name : ::String, "ApiKeyName"

    # The value associated with teh API key to use for authorization.
    member api_key_value : ::String, "ApiKeyValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " api_key_name="
      @api_key_name.inspect(io)
      io << ", api_key_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the additional parameters to use for the connection.
  class UpdateConnectionAuthRequestParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A `UpdateConnectionBasicAuthRequestParameters` object that contains
    # the authorization parameters for Basic authorization.
    member basic_auth_parameters : AWS::CloudWatchEvents::UpdateConnectionBasicAuthRequestParameters, "BasicAuthParameters"

    # A `UpdateConnectionOAuthRequestParameters` object that contains the
    # authorization parameters for OAuth authorization.
    member o_auth_parameters : AWS::CloudWatchEvents::UpdateConnectionOAuthRequestParameters, "OAuthParameters"

    # A `UpdateConnectionApiKeyAuthRequestParameters` object that contains
    # the authorization parameters for API key authorization.
    member api_key_auth_parameters : AWS::CloudWatchEvents::UpdateConnectionApiKeyAuthRequestParameters, "ApiKeyAuthParameters"

    # A `ConnectionHttpParameters` object that contains the additional
    # parameters to use for the connection.
    member invocation_http_parameters : AWS::CloudWatchEvents::ConnectionHttpParameters, "InvocationHttpParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " basic_auth_parameters="
      io << "[REDACTED]"
      io << ", o_auth_parameters="
      io << "[REDACTED]"
      io << ", api_key_auth_parameters="
      io << "[REDACTED]"
      io << ", invocation_http_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the Basic authorization parameters for the connection.
  class UpdateConnectionBasicAuthRequestParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user name to use for Basic authorization.
    member username : ::String, "Username"

    # The password associated with the user name to use for Basic
    # authorization.
    member password : ::String, "Password"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username="
      @username.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the OAuth authorization parameters to use for the connection.
  class UpdateConnectionOAuthClientRequestParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The client ID to use for OAuth authorization.
    member client_id : ::String, "ClientID"

    # The client secret assciated with the client ID to use for OAuth
    # authorization.
    member client_secret : ::String, "ClientSecret"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      @client_id.inspect(io)
      io << ", client_secret="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the OAuth request parameters to use for the connection.
  class UpdateConnectionOAuthRequestParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A `UpdateConnectionOAuthClientRequestParameters` object that contains
    # the client parameters to use for the connection when OAuth is
    # specified as the authorization type.
    member client_parameters : AWS::CloudWatchEvents::UpdateConnectionOAuthClientRequestParameters, "ClientParameters"

    # The URL to the authorization endpoint when OAuth is specified as the
    # authorization type.
    member authorization_endpoint : ::String, "AuthorizationEndpoint"

    # The method used to connect to the HTTP endpoint.
    member http_method : (AWS::CloudWatchEvents::ConnectionOAuthHttpMethod | ::String), "HttpMethod", converter: AWS::CloudWatchEvents::Converters::ConnectionOAuthHttpMethod

    # The additional HTTP parameters used for the OAuth authorization
    # request.
    member o_auth_http_parameters : AWS::CloudWatchEvents::ConnectionHttpParameters, "OAuthHttpParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_parameters="
      io << "[REDACTED]"
      io << ", authorization_endpoint="
      @authorization_endpoint.inspect(io)
      io << ", http_method="
      @http_method.inspect(io)
      io << ", o_auth_http_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the connection to update.
    member name : ::String, "Name", required: true

    # A description for the connection.
    member description : ::String, "Description"

    # The type of authorization to use for the connection.
    member authorization_type : (AWS::CloudWatchEvents::ConnectionAuthorizationType | ::String), "AuthorizationType", converter: AWS::CloudWatchEvents::Converters::ConnectionAuthorizationType

    # The authorization parameters to use for the connection.
    member auth_parameters : AWS::CloudWatchEvents::UpdateConnectionAuthRequestParameters, "AuthParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", authorization_type="
      @authorization_type.inspect(io)
      io << ", auth_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the connection that was updated.
    member connection_arn : ::String, "ConnectionArn"

    # The state of the connection that was updated.
    member connection_state : (AWS::CloudWatchEvents::ConnectionState | ::String), "ConnectionState", converter: AWS::CloudWatchEvents::Converters::ConnectionState

    # A time stamp for the time that the connection was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # A time stamp for the time that the connection was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # A time stamp for the time that the connection was last authorized.
    member last_authorized_time : ::Time, "LastAuthorizedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end
end
